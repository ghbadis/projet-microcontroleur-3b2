
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Project.c,42 :: 		void interrupt() {
;Project.c,43 :: 		if (intcon.INTF == 1) {
	BTFSS      INTCON+0, 1
	GOTO       L_interrupt0
;Project.c,44 :: 		intcon.INTF = 0;
	BCF        INTCON+0, 1
;Project.c,45 :: 		PORTD.RD2 = 1;
	BSF        PORTD+0, 2
;Project.c,46 :: 		PORTD.RD1 = 0;
	BCF        PORTD+0, 1
;Project.c,47 :: 		NB_Adherent++;
	INCF       _NB_Adherent+0, 1
	BTFSC      STATUS+0, 2
	INCF       _NB_Adherent+1, 1
;Project.c,48 :: 		X = 1;
	MOVLW      1
	MOVWF      _X+0
;Project.c,49 :: 		}
L_interrupt0:
;Project.c,50 :: 		if (intcon.RBIF == 1) {
	BTFSS      INTCON+0, 0
	GOTO       L_interrupt1
;Project.c,51 :: 		intcon.RBIF = 0;
	BCF        INTCON+0, 0
;Project.c,52 :: 		if (PORTB.RB4 == 1) {
	BTFSS      PORTB+0, 4
	GOTO       L_interrupt2
;Project.c,53 :: 		pot_read_potentiometre = 1;
	MOVLW      1
	MOVWF      _pot_read_potentiometre+0
;Project.c,54 :: 		PORTD.RD3 = 1;
	BSF        PORTD+0, 3
;Project.c,55 :: 		}
L_interrupt2:
;Project.c,56 :: 		if (PORTB.RB5 == 1) {
	BTFSS      PORTB+0, 5
	GOTO       L_interrupt3
;Project.c,57 :: 		pot_read_potentiometre2 = 1;
	MOVLW      1
	MOVWF      _pot_read_potentiometre2+0
;Project.c,58 :: 		PORTD.RD4 = 1;
	BSF        PORTD+0, 4
;Project.c,59 :: 		}
L_interrupt3:
;Project.c,60 :: 		if (PORTB.RB6 == 1) {
	BTFSS      PORTB+0, 6
	GOTO       L_interrupt4
;Project.c,61 :: 		pot_read_distance = 1;
	MOVLW      1
	MOVWF      _pot_read_distance+0
;Project.c,62 :: 		PORTD.RD5 = 1;
	BSF        PORTD+0, 5
;Project.c,63 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_interrupt5:
	DECFSZ     R13+0, 1
	GOTO       L_interrupt5
	DECFSZ     R12+0, 1
	GOTO       L_interrupt5
	DECFSZ     R11+0, 1
	GOTO       L_interrupt5
	NOP
	NOP
;Project.c,64 :: 		A = 1;
	MOVLW      1
	MOVWF      _A+0
;Project.c,65 :: 		}
L_interrupt4:
;Project.c,66 :: 		}
L_interrupt1:
;Project.c,67 :: 		if (intcon.T0IF == 1) {
	BTFSS      INTCON+0, 2
	GOTO       L_interrupt6
;Project.c,68 :: 		NB--;
	DECF       _NB+0, 1
;Project.c,69 :: 		if (NB == 0) {
	MOVF       _NB+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_interrupt7
;Project.c,70 :: 		PORTD.RD3 = 0;
	BCF        PORTD+0, 3
;Project.c,71 :: 		NB = 77;
	MOVLW      77
	MOVWF      _NB+0
;Project.c,72 :: 		}
L_interrupt7:
;Project.c,73 :: 		intcon.T0IF = 0;
	BCF        INTCON+0, 2
;Project.c,74 :: 		}
L_interrupt6:
;Project.c,75 :: 		}
L_end_interrupt:
L__interrupt41:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Project.c,77 :: 		void main() {
;Project.c,78 :: 		ADC_Init();
	CALL       _ADC_Init+0
;Project.c,79 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;Project.c,80 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,81 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,83 :: 		intcon.GIE = 1;
	BSF        INTCON+0, 7
;Project.c,84 :: 		intcon.INTE = 1;
	BSF        INTCON+0, 4
;Project.c,85 :: 		option_reg.INTEDG = 1;
	BSF        OPTION_REG+0, 6
;Project.c,86 :: 		intcon.RBIE = 1;
	BSF        INTCON+0, 3
;Project.c,87 :: 		option_reg.T0CS = 0;
	BCF        OPTION_REG+0, 5
;Project.c,88 :: 		option_reg.PSA = 0;
	BCF        OPTION_REG+0, 3
;Project.c,89 :: 		option_reg.PS0 = 1;
	BSF        OPTION_REG+0, 0
;Project.c,90 :: 		option_reg.PS1 = 1;
	BSF        OPTION_REG+0, 1
;Project.c,91 :: 		option_reg.PS2 = 1;
	BSF        OPTION_REG+0, 2
;Project.c,93 :: 		TRISD = 0;
	CLRF       TRISD+0
;Project.c,94 :: 		PORTD = 0;
	CLRF       PORTD+0
;Project.c,97 :: 		NB_Adherent = EEPROM_Read(0x20);
	MOVLW      32
	MOVWF      FARG_EEPROM_Read_Address+0
	CALL       _EEPROM_Read+0
	MOVF       R0+0, 0
	MOVWF      _NB_Adherent+0
	CLRF       _NB_Adherent+1
;Project.c,99 :: 		if (NB_Adherent == 0xFF) {
	MOVLW      0
	XORWF      _NB_Adherent+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main43
	MOVLW      255
	XORWF      _NB_Adherent+0, 0
L__main43:
	BTFSS      STATUS+0, 2
	GOTO       L_main8
;Project.c,100 :: 		NB_Adherent = 0;
	CLRF       _NB_Adherent+0
	CLRF       _NB_Adherent+1
;Project.c,101 :: 		EEPROM_Write(0x20, NB_Adherent);
	MOVLW      32
	MOVWF      FARG_EEPROM_Write_Address+0
	CLRF       FARG_EEPROM_Write_data_+0
	CALL       _EEPROM_Write+0
;Project.c,102 :: 		}
L_main8:
;Project.c,104 :: 		Lcd_Out(1, 1, txt1);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,105 :: 		Lcd_Out(2, 1, txt2);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,107 :: 		while (1) {
L_main9:
;Project.c,108 :: 		if (X == 1) {
	MOVF       _X+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main11
;Project.c,109 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,110 :: 		Lcd_Out(1, 1, txt3);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt3+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,111 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main12:
	DECFSZ     R13+0, 1
	GOTO       L_main12
	DECFSZ     R12+0, 1
	GOTO       L_main12
	DECFSZ     R11+0, 1
	GOTO       L_main12
	NOP
	NOP
;Project.c,113 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,114 :: 		Lcd_Out(1, 1, "Adherents:");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_Project+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,115 :: 		IntToStr(NB_Adherent, TempStr);
	MOVF       _NB_Adherent+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       _NB_Adherent+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      _TempStr+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;Project.c,116 :: 		Lcd_Out(2, 1, TempStr);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _TempStr+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,117 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main13:
	DECFSZ     R13+0, 1
	GOTO       L_main13
	DECFSZ     R12+0, 1
	GOTO       L_main13
	DECFSZ     R11+0, 1
	GOTO       L_main13
	NOP
	NOP
;Project.c,118 :: 		X = 0;
	CLRF       _X+0
;Project.c,120 :: 		}
L_main11:
;Project.c,121 :: 		if (A == 1) {
	MOVF       _A+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main14
;Project.c,122 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,123 :: 		Lcd_Out(1, 1, txt4);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt4+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,124 :: 		delay_ms(2000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main15:
	DECFSZ     R13+0, 1
	GOTO       L_main15
	DECFSZ     R12+0, 1
	GOTO       L_main15
	DECFSZ     R11+0, 1
	GOTO       L_main15
	NOP
	NOP
;Project.c,125 :: 		A = 0;
	CLRF       _A+0
;Project.c,126 :: 		}
L_main14:
;Project.c,128 :: 		if (pot_read_potentiometre) {
	MOVF       _pot_read_potentiometre+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main16
;Project.c,129 :: 		pot_read_potentiometre = 0;
	CLRF       _pot_read_potentiometre+0
;Project.c,130 :: 		adc_pot = ADC_Read(0);
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_pot+0
	MOVF       R0+1, 0
	MOVWF      _adc_pot+1
;Project.c,131 :: 		pot_percentage = (adc_pot * 2000.0) / 1023.0;
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      122
	MOVWF      R4+2
	MOVLW      137
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      192
	MOVWF      R4+1
	MOVLW      127
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _pot_percentage+0
	MOVF       R0+1, 0
	MOVWF      _pot_percentage+1
	MOVF       R0+2, 0
	MOVWF      _pot_percentage+2
	MOVF       R0+3, 0
	MOVWF      _pot_percentage+3
;Project.c,132 :: 		if (pot_percentage > Pot_Seuil) {
	MOVF       R0+0, 0
	MOVWF      R4+0
	MOVF       R0+1, 0
	MOVWF      R4+1
	MOVF       R0+2, 0
	MOVWF      R4+2
	MOVF       R0+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      22
	MOVWF      R0+2
	MOVLW      134
	MOVWF      R0+3
	CALL       _Compare_Double+0
	MOVLW      1
	BTFSC      STATUS+0, 0
	MOVLW      0
	MOVWF      R0+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main17
;Project.c,133 :: 		intcon.T0IE=1;
	BSF        INTCON+0, 5
;Project.c,134 :: 		}
L_main17:
;Project.c,135 :: 		}
L_main16:
;Project.c,137 :: 		if (pot_read_potentiometre2) {
	MOVF       _pot_read_potentiometre2+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main18
;Project.c,138 :: 		pot_read_potentiometre2 = 0;
	CLRF       _pot_read_potentiometre2+0
;Project.c,139 :: 		adc_pot = ADC_Read(1);
	MOVLW      1
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_pot+0
	MOVF       R0+1, 0
	MOVWF      _adc_pot+1
;Project.c,140 :: 		pot_percentage = (adc_pot * 2000.0) / 1023.0;
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      122
	MOVWF      R4+2
	MOVLW      137
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      192
	MOVWF      R4+1
	MOVLW      127
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _pot_percentage+0
	MOVF       R0+1, 0
	MOVWF      _pot_percentage+1
	MOVF       R0+2, 0
	MOVWF      _pot_percentage+2
	MOVF       R0+3, 0
	MOVWF      _pot_percentage+3
;Project.c,141 :: 		if (pot_percentage > Pot_Seuil) {
	MOVF       R0+0, 0
	MOVWF      R4+0
	MOVF       R0+1, 0
	MOVWF      R4+1
	MOVF       R0+2, 0
	MOVWF      R4+2
	MOVF       R0+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      22
	MOVWF      R0+2
	MOVLW      134
	MOVWF      R0+3
	CALL       _Compare_Double+0
	MOVLW      1
	BTFSC      STATUS+0, 0
	MOVLW      0
	MOVWF      R0+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main19
;Project.c,142 :: 		PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
	BSF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main20:
	DECFSZ     R13+0, 1
	GOTO       L_main20
	DECFSZ     R12+0, 1
	GOTO       L_main20
	DECFSZ     R11+0, 1
	GOTO       L_main20
	NOP
	NOP
	BCF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main21:
	DECFSZ     R13+0, 1
	GOTO       L_main21
	DECFSZ     R12+0, 1
	GOTO       L_main21
	DECFSZ     R11+0, 1
	GOTO       L_main21
	NOP
	NOP
;Project.c,143 :: 		PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
	BSF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main22:
	DECFSZ     R13+0, 1
	GOTO       L_main22
	DECFSZ     R12+0, 1
	GOTO       L_main22
	DECFSZ     R11+0, 1
	GOTO       L_main22
	NOP
	NOP
	BCF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main23:
	DECFSZ     R13+0, 1
	GOTO       L_main23
	DECFSZ     R12+0, 1
	GOTO       L_main23
	DECFSZ     R11+0, 1
	GOTO       L_main23
	NOP
	NOP
;Project.c,144 :: 		PORTD.RD4 = 1; delay_ms(500); PORTD.RD4 = 0; delay_ms(500);
	BSF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main24:
	DECFSZ     R13+0, 1
	GOTO       L_main24
	DECFSZ     R12+0, 1
	GOTO       L_main24
	DECFSZ     R11+0, 1
	GOTO       L_main24
	NOP
	NOP
	BCF        PORTD+0, 4
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main25:
	DECFSZ     R13+0, 1
	GOTO       L_main25
	DECFSZ     R12+0, 1
	GOTO       L_main25
	DECFSZ     R11+0, 1
	GOTO       L_main25
	NOP
	NOP
;Project.c,145 :: 		}
L_main19:
;Project.c,146 :: 		}
L_main18:
;Project.c,148 :: 		if (pot_read_distance) {
	MOVF       _pot_read_distance+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main26
;Project.c,149 :: 		pot_read_distance = 0;
	CLRF       _pot_read_distance+0
;Project.c,150 :: 		adc_dis = ADC_Read(2);
	MOVLW      2
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_dis+0
	MOVF       R0+1, 0
	MOVWF      _adc_dis+1
;Project.c,151 :: 		pot_distance = (adc_dis * 100000.0) / 1023.0;
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      80
	MOVWF      R4+1
	MOVLW      67
	MOVWF      R4+2
	MOVLW      143
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      192
	MOVWF      R4+1
	MOVLW      127
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _pot_distance+0
	MOVF       R0+1, 0
	MOVWF      _pot_distance+1
	MOVF       R0+2, 0
	MOVWF      _pot_distance+2
	MOVF       R0+3, 0
	MOVWF      _pot_distance+3
;Project.c,152 :: 		if (pot_distance > Pot_dis) {
	MOVF       R0+0, 0
	MOVWF      R4+0
	MOVF       R0+1, 0
	MOVWF      R4+1
	MOVF       R0+2, 0
	MOVWF      R4+2
	MOVF       R0+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      64
	MOVWF      R0+1
	MOVLW      28
	MOVWF      R0+2
	MOVLW      139
	MOVWF      R0+3
	CALL       _Compare_Double+0
	MOVLW      1
	BTFSC      STATUS+0, 0
	MOVLW      0
	MOVWF      R0+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main27
;Project.c,153 :: 		PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
	BSF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main28:
	DECFSZ     R13+0, 1
	GOTO       L_main28
	DECFSZ     R12+0, 1
	GOTO       L_main28
	DECFSZ     R11+0, 1
	GOTO       L_main28
	NOP
	NOP
	BCF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main29:
	DECFSZ     R13+0, 1
	GOTO       L_main29
	DECFSZ     R12+0, 1
	GOTO       L_main29
	DECFSZ     R11+0, 1
	GOTO       L_main29
	NOP
	NOP
;Project.c,154 :: 		PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
	BSF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main30:
	DECFSZ     R13+0, 1
	GOTO       L_main30
	DECFSZ     R12+0, 1
	GOTO       L_main30
	DECFSZ     R11+0, 1
	GOTO       L_main30
	NOP
	NOP
	BCF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main31:
	DECFSZ     R13+0, 1
	GOTO       L_main31
	DECFSZ     R12+0, 1
	GOTO       L_main31
	DECFSZ     R11+0, 1
	GOTO       L_main31
	NOP
	NOP
;Project.c,155 :: 		PORTD.RD5 = 1; delay_ms(500); PORTD.RD5 = 0; delay_ms(500);
	BSF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main32:
	DECFSZ     R13+0, 1
	GOTO       L_main32
	DECFSZ     R12+0, 1
	GOTO       L_main32
	DECFSZ     R11+0, 1
	GOTO       L_main32
	NOP
	NOP
	BCF        PORTD+0, 5
	MOVLW      3
	MOVWF      R11+0
	MOVLW      138
	MOVWF      R12+0
	MOVLW      85
	MOVWF      R13+0
L_main33:
	DECFSZ     R13+0, 1
	GOTO       L_main33
	DECFSZ     R12+0, 1
	GOTO       L_main33
	DECFSZ     R11+0, 1
	GOTO       L_main33
	NOP
	NOP
;Project.c,156 :: 		}
L_main27:
;Project.c,157 :: 		}
L_main26:
;Project.c,159 :: 		PORTD.RD1 = 1;
	BSF        PORTD+0, 1
;Project.c,160 :: 		PORTD.RD2 = 0;
	BCF        PORTD+0, 2
;Project.c,161 :: 		PORTD.RD3 = 0;
	BCF        PORTD+0, 3
;Project.c,162 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main34:
	DECFSZ     R13+0, 1
	GOTO       L_main34
	DECFSZ     R12+0, 1
	GOTO       L_main34
	DECFSZ     R11+0, 1
	GOTO       L_main34
	NOP
	NOP
;Project.c,163 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Project.c,164 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main35:
	DECFSZ     R13+0, 1
	GOTO       L_main35
	DECFSZ     R12+0, 1
	GOTO       L_main35
	DECFSZ     R11+0, 1
	GOTO       L_main35
	NOP
	NOP
;Project.c,166 :: 		adc_value = ADC_Read(3);
	MOVLW      3
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_value+0
	MOVF       R0+1, 0
	MOVWF      _adc_value+1
;Project.c,167 :: 		analog_voltage = (adc_value * 5.0) / 1023.0;
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      32
	MOVWF      R4+2
	MOVLW      129
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      192
	MOVWF      R4+1
	MOVLW      127
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      FLOC__main+0
	MOVF       R0+1, 0
	MOVWF      FLOC__main+1
	MOVF       R0+2, 0
	MOVWF      FLOC__main+2
	MOVF       R0+3, 0
	MOVWF      FLOC__main+3
	MOVF       FLOC__main+0, 0
	MOVWF      _analog_voltage+0
	MOVF       FLOC__main+1, 0
	MOVWF      _analog_voltage+1
	MOVF       FLOC__main+2, 0
	MOVWF      _analog_voltage+2
	MOVF       FLOC__main+3, 0
	MOVWF      _analog_voltage+3
;Project.c,168 :: 		temperature = Coef * analog_voltage;
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      72
	MOVWF      R0+2
	MOVLW      133
	MOVWF      R0+3
	MOVF       FLOC__main+0, 0
	MOVWF      R4+0
	MOVF       FLOC__main+1, 0
	MOVWF      R4+1
	MOVF       FLOC__main+2, 0
	MOVWF      R4+2
	MOVF       FLOC__main+3, 0
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _temperature+0
	MOVF       R0+1, 0
	MOVWF      _temperature+1
	MOVF       R0+2, 0
	MOVWF      _temperature+2
	MOVF       R0+3, 0
	MOVWF      _temperature+3
;Project.c,169 :: 		FloatToStr(analog_voltage, VoltageStr);
	MOVF       FLOC__main+0, 0
	MOVWF      FARG_FloatToStr_fnum+0
	MOVF       FLOC__main+1, 0
	MOVWF      FARG_FloatToStr_fnum+1
	MOVF       FLOC__main+2, 0
	MOVWF      FARG_FloatToStr_fnum+2
	MOVF       FLOC__main+3, 0
	MOVWF      FARG_FloatToStr_fnum+3
	MOVLW      _VoltageStr+0
	MOVWF      FARG_FloatToStr_str+0
	CALL       _FloatToStr+0
;Project.c,170 :: 		FloatToStr(temperature, TempStr);
	MOVF       _temperature+0, 0
	MOVWF      FARG_FloatToStr_fnum+0
	MOVF       _temperature+1, 0
	MOVWF      FARG_FloatToStr_fnum+1
	MOVF       _temperature+2, 0
	MOVWF      FARG_FloatToStr_fnum+2
	MOVF       _temperature+3, 0
	MOVWF      FARG_FloatToStr_fnum+3
	MOVLW      _TempStr+0
	MOVWF      FARG_FloatToStr_str+0
	CALL       _FloatToStr+0
;Project.c,172 :: 		Lcd_Out(1, 1, "Temp: ");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_Project+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,173 :: 		Lcd_Out(1, 7, TempStr);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _TempStr+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Project.c,174 :: 		delay_ms(1000);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main36:
	DECFSZ     R13+0, 1
	GOTO       L_main36
	DECFSZ     R12+0, 1
	GOTO       L_main36
	DECFSZ     R11+0, 1
	GOTO       L_main36
	NOP
	NOP
;Project.c,176 :: 		if (temperature > temperature_Seuil) {
	MOVF       _temperature+0, 0
	MOVWF      R4+0
	MOVF       _temperature+1, 0
	MOVWF      R4+1
	MOVF       _temperature+2, 0
	MOVWF      R4+2
	MOVF       _temperature+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      96
	MOVWF      R0+2
	MOVLW      131
	MOVWF      R0+3
	CALL       _Compare_Double+0
	MOVLW      1
	BTFSC      STATUS+0, 0
	MOVLW      0
	MOVWF      R0+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main37
;Project.c,177 :: 		PORTD.RD0 = 1;
	BSF        PORTD+0, 0
;Project.c,178 :: 		} else {
	GOTO       L_main38
L_main37:
;Project.c,179 :: 		PORTD.RD0 = 0;
	BCF        PORTD+0, 0
;Project.c,180 :: 		}
L_main38:
;Project.c,182 :: 		delay_ms(2000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main39:
	DECFSZ     R13+0, 1
	GOTO       L_main39
	DECFSZ     R12+0, 1
	GOTO       L_main39
	DECFSZ     R11+0, 1
	GOTO       L_main39
	NOP
	NOP
;Project.c,183 :: 		}
	GOTO       L_main9
;Project.c,184 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
