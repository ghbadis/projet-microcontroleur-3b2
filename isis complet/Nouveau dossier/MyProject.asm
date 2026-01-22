
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;MyProject.c,39 :: 		void interrupt () {
;MyProject.c,40 :: 		if (intcon.intf == 1)
	BTFSS      INTCON+0, 1
	GOTO       L_interrupt0
;MyProject.c,42 :: 		intcon.intf =0;
	BCF        INTCON+0, 1
;MyProject.c,43 :: 		PORTD.RD2 = 1;
	BSF        PORTD+0, 2
;MyProject.c,44 :: 		PORTD.RD1 = 0;
	BCF        PORTD+0, 1
;MyProject.c,45 :: 		NB_Adherent ++;
	INCF       _NB_Adherent+0, 1
	BTFSC      STATUS+0, 2
	INCF       _NB_Adherent+1, 1
;MyProject.c,46 :: 		x=1;
	MOVLW      1
	MOVWF      _x+0
;MyProject.c,48 :: 		}
L_interrupt0:
;MyProject.c,49 :: 		if (intcon.RBIF == 1) {
	BTFSS      INTCON+0, 0
	GOTO       L_interrupt1
;MyProject.c,50 :: 		intcon.RBIF = 0;
	BCF        INTCON+0, 0
;MyProject.c,51 :: 		if (PORTB.RB4 == 1) {
	BTFSS      PORTB+0, 4
	GOTO       L_interrupt2
;MyProject.c,52 :: 		read_frequence = 1;
	MOVLW      1
	MOVWF      _read_frequence+0
;MyProject.c,53 :: 		PORTD.RD3 = 1;
	BSF        PORTD+0, 3
;MyProject.c,54 :: 		}
L_interrupt2:
;MyProject.c,55 :: 		if (PORTB.RB5 == 1) {
	BTFSS      PORTB+0, 5
	GOTO       L_interrupt3
;MyProject.c,56 :: 		PORTD.RD4 = 1;
	BSF        PORTD+0, 4
;MyProject.c,57 :: 		read_frequence = 1;
	MOVLW      1
	MOVWF      _read_frequence+0
;MyProject.c,58 :: 		}
L_interrupt3:
;MyProject.c,59 :: 		if (PORTB.RB6 == 1) {
	BTFSS      PORTB+0, 6
	GOTO       L_interrupt4
;MyProject.c,60 :: 		PORTD.RD5 = 1;
	BSF        PORTD+0, 5
;MyProject.c,61 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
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
;MyProject.c,62 :: 		read_distance = 1;
	MOVLW      1
	MOVWF      _read_distance+0
;MyProject.c,63 :: 		A=1;
	MOVLW      1
	MOVWF      _A+0
;MyProject.c,64 :: 		}
L_interrupt4:
;MyProject.c,65 :: 		}
L_interrupt1:
;MyProject.c,66 :: 		if (intcon.T0IF ==1)
	BTFSS      INTCON+0, 2
	GOTO       L_interrupt6
;MyProject.c,67 :: 		{NB--;
	DECF       _NB+0, 1
;MyProject.c,68 :: 		if (NB==0) {
	MOVF       _NB+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_interrupt7
;MyProject.c,69 :: 		PORTD.RD3=0;
	BCF        PORTD+0, 3
;MyProject.c,70 :: 		NB=77;
	MOVLW      77
	MOVWF      _NB+0
;MyProject.c,71 :: 		}
L_interrupt7:
;MyProject.c,72 :: 		intcon.T0IF=0;
	BCF        INTCON+0, 2
;MyProject.c,73 :: 		}
L_interrupt6:
;MyProject.c,74 :: 		}
L_end_interrupt:
L__interrupt33:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;MyProject.c,76 :: 		void main() {
;MyProject.c,77 :: 		ADC_Init();
	CALL       _ADC_Init+0
;MyProject.c,78 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;MyProject.c,79 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject.c,80 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject.c,82 :: 		intcon.Gie =1;
	BSF        INTCON+0, 7
;MyProject.c,83 :: 		intcon.inte =1;
	BSF        INTCON+0, 4
;MyProject.c,84 :: 		option_reg.intedg =1;
	BSF        OPTION_REG+0, 6
;MyProject.c,85 :: 		intcon.Rbie =1;
	BSF        INTCON+0, 3
;MyProject.c,86 :: 		option_reg.T0CS = 0;
	BCF        OPTION_REG+0, 5
;MyProject.c,87 :: 		option_reg.PSA = 0;
	BCF        OPTION_REG+0, 3
;MyProject.c,88 :: 		option_reg.PS0 = 0;
	BCF        OPTION_REG+0, 0
;MyProject.c,89 :: 		option_reg.PS1 = 0;
	BCF        OPTION_REG+0, 1
;MyProject.c,90 :: 		option_reg.PS2 = 0;
	BCF        OPTION_REG+0, 2
;MyProject.c,92 :: 		TRISD = 0;
	CLRF       TRISD+0
;MyProject.c,93 :: 		PORTD = 0;
	CLRF       PORTD+0
;MyProject.c,94 :: 		Lcd_Out(1, 1, txt1);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,95 :: 		Lcd_Out(2, 1, txt2);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,97 :: 		while (1) {
L_main8:
;MyProject.c,99 :: 		if (x==1){
	MOVF       _x+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main10
;MyProject.c,100 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject.c,101 :: 		Lcd_Out(1, 1, "Bienvenue");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_MyProject+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,102 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_main11:
	DECFSZ     R13+0, 1
	GOTO       L_main11
	DECFSZ     R12+0, 1
	GOTO       L_main11
	DECFSZ     R11+0, 1
	GOTO       L_main11
	NOP
;MyProject.c,103 :: 		x=0;
	CLRF       _x+0
;MyProject.c,104 :: 		}
L_main10:
;MyProject.c,106 :: 		if (read_frequence2) {
	MOVF       _read_frequence2+0, 0
	IORWF      _read_frequence2+1, 0
	IORWF      _read_frequence2+2, 0
	IORWF      _read_frequence2+3, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main12
;MyProject.c,107 :: 		read_frequence2 = 0;
	CLRF       _read_frequence2+0
	CLRF       _read_frequence2+1
	CLRF       _read_frequence2+2
	CLRF       _read_frequence2+3
;MyProject.c,108 :: 		adc_frq = ADC_Read(1);
	MOVLW      1
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_frq+0
	MOVF       R0+1, 0
	MOVWF      _adc_frq+1
;MyProject.c,109 :: 		pot_pourcentage = (adc_frq * 2000.0) / 1023.0;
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
	MOVWF      _pot_pourcentage+0
	MOVF       R0+1, 0
	MOVWF      _pot_pourcentage+1
	MOVF       R0+2, 0
	MOVWF      _pot_pourcentage+2
	MOVF       R0+3, 0
	MOVWF      _pot_pourcentage+3
;MyProject.c,110 :: 		if (pot_pourcentage > FREQUENCE_MAX) {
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
	GOTO       L_main13
;MyProject.c,112 :: 		PORTD.RD3 =1 ;
	BSF        PORTD+0, 3
;MyProject.c,113 :: 		intcon.T0IE =1 ;
	BSF        INTCON+0, 5
;MyProject.c,114 :: 		}
L_main13:
;MyProject.c,115 :: 		}
L_main12:
;MyProject.c,117 :: 		if (read_frequence) {
	MOVF       _read_frequence+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main14
;MyProject.c,118 :: 		read_frequence = 0;
	CLRF       _read_frequence+0
;MyProject.c,119 :: 		adc_frq = ADC_Read(1);
	MOVLW      1
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_frq+0
	MOVF       R0+1, 0
	MOVWF      _adc_frq+1
;MyProject.c,120 :: 		pot_pourcentage = (adc_frq * 2000.0) / 1023.0;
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
	MOVWF      _pot_pourcentage+0
	MOVF       R0+1, 0
	MOVWF      _pot_pourcentage+1
	MOVF       R0+2, 0
	MOVWF      _pot_pourcentage+2
	MOVF       R0+3, 0
	MOVWF      _pot_pourcentage+3
;MyProject.c,121 :: 		if (pot_pourcentage > FREQUENCE_MAX) {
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
	GOTO       L_main15
;MyProject.c,122 :: 		PORTD.RD1 = 1;
	BSF        PORTD+0, 1
;MyProject.c,123 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main16:
	DECFSZ     R13+0, 1
	GOTO       L_main16
	DECFSZ     R12+0, 1
	GOTO       L_main16
	DECFSZ     R11+0, 1
	GOTO       L_main16
	NOP
	NOP
;MyProject.c,124 :: 		PORTD.RD1 = 0;
	BCF        PORTD+0, 1
;MyProject.c,125 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main17:
	DECFSZ     R13+0, 1
	GOTO       L_main17
	DECFSZ     R12+0, 1
	GOTO       L_main17
	DECFSZ     R11+0, 1
	GOTO       L_main17
	NOP
	NOP
;MyProject.c,126 :: 		PORTD.RD1 = 1;
	BSF        PORTD+0, 1
;MyProject.c,127 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main18:
	DECFSZ     R13+0, 1
	GOTO       L_main18
	DECFSZ     R12+0, 1
	GOTO       L_main18
	DECFSZ     R11+0, 1
	GOTO       L_main18
	NOP
	NOP
;MyProject.c,128 :: 		PORTD.RD1 = 0;
	BCF        PORTD+0, 1
;MyProject.c,129 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main19:
	DECFSZ     R13+0, 1
	GOTO       L_main19
	DECFSZ     R12+0, 1
	GOTO       L_main19
	DECFSZ     R11+0, 1
	GOTO       L_main19
	NOP
	NOP
;MyProject.c,130 :: 		}
L_main15:
;MyProject.c,131 :: 		}
L_main14:
;MyProject.c,133 :: 		if (read_distance) {
	MOVF       _read_distance+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main20
;MyProject.c,134 :: 		read_distance = 0;
	CLRF       _read_distance+0
;MyProject.c,135 :: 		adc_dis = ADC_Read(2);
	MOVLW      2
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_dis+0
	MOVF       R0+1, 0
	MOVWF      _adc_dis+1
;MyProject.c,136 :: 		pot_distance = (adc_dis * 10000.0) / 1023.0;
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      64
	MOVWF      R4+1
	MOVLW      28
	MOVWF      R4+2
	MOVLW      140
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
;MyProject.c,137 :: 		if (pot_distance > DISTANCE_MAX) {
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
	GOTO       L_main21
;MyProject.c,138 :: 		if (A == 1) {
	MOVF       _A+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main22
;MyProject.c,139 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject.c,140 :: 		Lcd_Out(1, 1, "Bravo!");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_MyProject+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,141 :: 		A=0;
	CLRF       _A+0
;MyProject.c,142 :: 		}
L_main22:
;MyProject.c,143 :: 		PORTD.RD2 = 1;
	BSF        PORTD+0, 2
;MyProject.c,144 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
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
;MyProject.c,145 :: 		PORTD.RD2 = 0;
	BCF        PORTD+0, 2
;MyProject.c,146 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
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
;MyProject.c,147 :: 		PORTD.RD2 = 1;
	BSF        PORTD+0, 2
;MyProject.c,148 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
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
;MyProject.c,149 :: 		PORTD.RD2 = 0;
	BCF        PORTD+0, 2
;MyProject.c,150 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main26:
	DECFSZ     R13+0, 1
	GOTO       L_main26
	DECFSZ     R12+0, 1
	GOTO       L_main26
	DECFSZ     R11+0, 1
	GOTO       L_main26
	NOP
	NOP
;MyProject.c,152 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_main27:
	DECFSZ     R13+0, 1
	GOTO       L_main27
	DECFSZ     R12+0, 1
	GOTO       L_main27
	DECFSZ     R11+0, 1
	GOTO       L_main27
	NOP
;MyProject.c,153 :: 		}
L_main21:
;MyProject.c,155 :: 		}
L_main20:
;MyProject.c,157 :: 		PORTD.RD1 = 1;
	BSF        PORTD+0, 1
;MyProject.c,158 :: 		PORTD.RD2 = 0;
	BCF        PORTD+0, 2
;MyProject.c,159 :: 		PORTD.RD3 = 0;
	BCF        PORTD+0, 3
;MyProject.c,160 :: 		PORTD.RD4 = 0;
	BCF        PORTD+0, 4
;MyProject.c,161 :: 		PORTD.RD5 = 0;
	BCF        PORTD+0, 5
;MyProject.c,163 :: 		adc_temp = ADC_Read(3);
	MOVLW      3
	MOVWF      FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_temp+0
	MOVF       R0+1, 0
	MOVWF      _adc_temp+1
;MyProject.c,164 :: 		analog_voltage = (adc_temp * 5.0) / 1023.0;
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
;MyProject.c,165 :: 		temperature = Coef * analog_voltage;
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
;MyProject.c,166 :: 		FloatToStr(analog_voltage, VoltageStr);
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
;MyProject.c,167 :: 		FloatToStr(temperature, TempStr);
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
;MyProject.c,169 :: 		if (temperature > TEMPERATURE_MAX) {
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
	GOTO       L_main28
;MyProject.c,170 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;MyProject.c,171 :: 		PORTD.RD0 = 1;
	BSF        PORTD+0, 0
;MyProject.c,172 :: 		Lcd_Out(1, 1, "Temp: ");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr3_MyProject+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,173 :: 		Lcd_Out(1, 7, TempStr);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _TempStr+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,174 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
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
;MyProject.c,175 :: 		} else {
	GOTO       L_main30
L_main28:
;MyProject.c,176 :: 		PORTD.RD0 = 0;
	BCF        PORTD+0, 0
;MyProject.c,177 :: 		Lcd_Out(1, 1, txt1);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt1+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,178 :: 		Lcd_Out(2, 1, txt2);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;MyProject.c,179 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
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
;MyProject.c,180 :: 		}
L_main30:
;MyProject.c,182 :: 		}
	GOTO       L_main8
;MyProject.c,183 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
