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
unsigned int adc_temp;
unsigned int adc_frq;
unsigned int adc_dis;
float analog_voltage;
float temperature;
float pot_pourcentage;
float pot_distance;
char read_frequence = 0;
char read_distance = 0;
float read_frequence2 = 0;
char TempStr[16];
char VoltageStr[16];
char txt1[] = "Bienvenue Sporty!";
char txt2[] = "Dhia Chaabene";
char A=0;
char x=0;
char NB = 77;


#define Coef 100
#define TEMPERATURE_MAX 28.0
#define FREQUENCE_MAX 150.0
#define DISTANCE_MAX 5000.0

void interrupt () {
if (intcon.intf == 1)
{
intcon.intf =0;
PORTD.RD2 = 1;
PORTD.RD1 = 0;
NB_Adherent ++;
x=1;

}
if (intcon.RBIF == 1) {
intcon.RBIF = 0;
if (PORTB.RB4 == 1) {
read_frequence = 1;
PORTD.RD3 = 1;
}
if (PORTB.RB5 == 1) {
PORTD.RD4 = 1;
read_frequence = 1;
}
if (PORTB.RB6 == 1) {
PORTD.RD5 = 1;
Delay_ms(1000);
read_distance = 1;
A=1;
}
}
if (intcon.T0IF ==1)
{NB--;
if (NB==0) {
PORTD.RD3=0;
NB=77;
}
intcon.T0IF=0;
}
}

void main() {
    ADC_Init();
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    intcon.Gie =1;
    intcon.inte =1;
    option_reg.intedg =1;
    intcon.Rbie =1;
    option_reg.T0CS = 0;
    option_reg.PSA = 0;
    option_reg.PS0 = 0;
    option_reg.PS1 = 0;
    option_reg.PS2 = 0;

    TRISD = 0;
    PORTD = 0;
        Lcd_Out(1, 1, txt1);
        Lcd_Out(2, 1, txt2);

    while (1) {

    if (x==1){
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Out(1, 1, "Bienvenue");
    delay_ms(3000);
    x=0;
    }

    if (read_frequence2) {
    read_frequence2 = 0;
    adc_frq = ADC_Read(1);
    pot_pourcentage = (adc_frq * 2000.0) / 1023.0;
    if (pot_pourcentage > FREQUENCE_MAX) {

    PORTD.RD3 =1 ;
    intcon.T0IE =1 ;
    }
    }

    if (read_frequence) {
    read_frequence = 0;
    adc_frq = ADC_Read(1);
    pot_pourcentage = (adc_frq * 2000.0) / 1023.0;
    if (pot_pourcentage > FREQUENCE_MAX) {
    PORTD.RD1 = 1;
    Delay_ms(500);
    PORTD.RD1 = 0;
    Delay_ms(500);
    PORTD.RD1 = 1;
    Delay_ms(500);
    PORTD.RD1 = 0;
    Delay_ms(500);
    }
    }

    if (read_distance) {
    read_distance = 0;
    adc_dis = ADC_Read(2);
    pot_distance = (adc_dis * 10000.0) / 1023.0;
    if (pot_distance > DISTANCE_MAX) {
    if (A == 1) {
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Out(1, 1, "Bravo!");
    A=0;
    }
    PORTD.RD2 = 1;
    Delay_ms(500);
    PORTD.RD2 = 0;
    Delay_ms(500);
    PORTD.RD2 = 1;
    Delay_ms(500);
    PORTD.RD2 = 0;
    Delay_ms(500);

    delay_ms(3000);
    }

    }

    PORTD.RD1 = 1;
    PORTD.RD2 = 0;
    PORTD.RD3 = 0;
    PORTD.RD4 = 0;
    PORTD.RD5 = 0;

        adc_temp = ADC_Read(3);
        analog_voltage = (adc_temp * 5.0) / 1023.0;
        temperature = Coef * analog_voltage;
        FloatToStr(analog_voltage, VoltageStr);
        FloatToStr(temperature, TempStr);

        if (temperature > TEMPERATURE_MAX) {
            Lcd_Cmd(_LCD_CLEAR);
            PORTD.RD0 = 1;
            Lcd_Out(1, 1, "Temp: ");
            Lcd_Out(1, 7, TempStr);
            Delay_ms(1000);
        } else {
            PORTD.RD0 = 0;
            Lcd_Out(1, 1, txt1);
            Lcd_Out(2, 1, txt2);
            Delay_ms(1000);
        }

    }
}