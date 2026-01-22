sbit LCD_RS at RC4_bit;
sbit LCD_EN at RC5_bit;
sbit LCD_D4 at RC0_bit;
sbit LCD_D5 at RC1_bit;
sbit LCD_D6 at RC2_bit;
sbit LCD_D7 at RC3_bit;
sbit LCD_RS_Direction at TRISC4_bit;
sbit LCD_EN_Direction at TRISC5_bit;
sbit LCD_D4_Direction at TRISC0_bit;
sbit LCD_D5_Direction at TRISC1_bit;
sbit LCD_D6_Direction at TRISC2_bit;
sbit LCD_D7_Direction at TRISC3_bit;


unsigned int NB_Adherent = 0;
unsigned int adc_value;
unsigned int adc_pot;
unsigned int adc_dis;
float analog_voltage;
float temperature;
float pot_percentage;
float pot_distance;
char TempStr[16];
char VoltageStr[16];
char pot_read_potentiometre = 0;
char pot_read_potentiometre2 = 0;
char pot_read_distance = 0;
char A = 0;
char X = 0;
char txt1[] = "Bienvenue Sporty!";
char txt2[] = "Badis Ghaoui";
char txt3[] = "bienvenue ";
char txt4[] = "BRAVO ";
char NB = 77;


#define Coef 100
#define temperature_Seuil 28.0
#define Pot_Seuil 150.0
#define Pot_dis 5000.0

void interrupt() {
    if (intcon.INTF == 1) {
        intcon.INTF = 0;
        PORTD.RD2 = 1;
        PORTD.RD1 = 0;
        NB_Adherent++;
        X = 1;
    }
    if (intcon.RBIF == 1) {
        intcon.RBIF = 0;
        if (PORTB.RB4 == 1) {
            pot_read_potentiometre = 1;
            PORTD.RD3 = 1;
        }
        if (PORTB.RB5 == 1) {
            pot_read_potentiometre2 = 1;
            PORTD.RD4 = 1;
        }
        if (PORTB.RB6 == 1) {
            pot_read_distance = 1;
            PORTD.RD5 = 1;
            delay_ms(1000);
            A = 1;
        }
    }
    if (intcon.T0IF == 1) {
        NB--;
        if (NB == 0) {
            PORTD.RD3 = 0;
            NB = 77;
        }
        intcon.T0IF = 0;
    }
}

void main() {
    ADC_Init();
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    intcon.GIE = 1;
    intcon.INTE = 1;
    option_reg.INTEDG = 1;
    intcon.RBIE = 1;
    option_reg.T0CS = 0;
    option_reg.PSA = 0;
    option_reg.PS0 = 1;
    option_reg.PS1 = 1;
    option_reg.PS2 = 1;

    TRISD = 0;
    PORTD = 0;


    NB_Adherent = EEPROM_Read(0x20);

     if (NB_Adherent == 0xFF) {
        NB_Adherent = 0;
        EEPROM_Write(0x20, NB_Adherent);
    }

    Lcd_Out(1, 1, txt1);
    Lcd_Out(2, 1, txt2);

    while (1) {
        if (X == 1) {
            Lcd_Cmd(_LCD_CLEAR);
            Lcd_Out(1, 1, txt3);
            delay_ms(1000);

            Lcd_Cmd(_LCD_CLEAR);
            Lcd_Out(1, 1, "Adherents:");
            IntToStr(NB_Adherent, TempStr);
            Lcd_Out(2, 1, TempStr);
            delay_ms(1000);
            X = 0;

        }
        if (A == 1) {
            Lcd_Cmd(_LCD_CLEAR);
            Lcd_Out(1, 1, txt4);
            delay_ms(2000);
            A = 0;
        }

        if (pot_read_potentiometre) {
            pot_read_potentiometre = 0;
            adc_pot = ADC_Read(0);
            pot_percentage = (adc_pot * 2000.0) / 1023.0;
            if (pot_percentage > Pot_Seuil) {
             intcon.T0IE=1;
            }
        }

        if (pot_read_potentiometre2) {
            pot_read_potentiometre2 = 0;
            adc_pot = ADC_Read(1);
            pot_percentage = (adc_pot * 2000.0) / 1023.0;
            if (pot_percentage > Pot_Seuil) {
                PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
                PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
                PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
            }
        }

        if (pot_read_distance) {
            pot_read_distance = 0;
            adc_dis = ADC_Read(2);
            pot_distance = (adc_dis * 100000.0) / 1023.0;
            if (pot_distance > Pot_dis) {
                PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
                PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
                PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
            }
        }

        PORTD.RD1 = 1;
        PORTD.RD2 = 0;
        PORTD.RD3 = 0;
        delay_ms(1000);
        Lcd_Cmd(_LCD_CLEAR);
        delay_ms(1000);

        adc_value = ADC_Read(3);
        analog_voltage = (adc_value * 5.0) / 1023.0;
        temperature = Coef * analog_voltage;
        FloatToStr(analog_voltage, VoltageStr);
        FloatToStr(temperature, TempStr);

        Lcd_Out(1, 1, "Temp: ");
        Lcd_Out(1, 7, TempStr);
        delay_ms(1000);

        if (temperature > temperature_Seuil) {
            PORTD.RD0 = 1;
        } else {
            PORTD.RD0 = 0;
        }

        delay_ms(2000);
    }
}