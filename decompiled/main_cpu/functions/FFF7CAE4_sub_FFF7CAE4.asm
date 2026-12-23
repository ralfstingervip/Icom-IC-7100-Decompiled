; ============================================================================
; Function: sub_FFF7CAE4
; Address:  0xFFF7CAE4 - 0xFFF7CB76 (size=146 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C2A2 (sub_FFF7C236) [Code_Near_Call]
; ============================================================================

sub_FFF7CAE4:
  FFF7CAE4  FDC125            shll    #1, r2, r5
  FFF7CAE7  FCDB52            scgeu.l r5
  FFF7CAEA  2310              bltu.b  loc_FFF7CAFA  ; XREF OUT: 0xFFF7CAFA:loc_FFF7CAFA
  FFF7CAEC  7E02              not     r2
  FFF7CAEE  7E11              neg     r1
  FFF7CAF0  FD742200          adc     #0, r2
  FFF7CAF4  FD6C15            rotr    #1, r5
  FFF7CAF7  0B                bra.s   loc_FFF7CAFA  ; XREF OUT: 0xFFF7CAFA:loc_FFF7CAFA
loc_FFF7CAF8:
  ; XREF IN: 0xFFF7C2A2(Code_Near_Call)
  FFF7CAF8  6605              mov.l   #0, r5
loc_FFF7CAFA:
  ; XREF IN: 0xFFF7CAEA(Code_Near_Jump), 0xFFF7CAF7(Code_Near_Jump)
  FFF7CAFA  6102              cmp     #0, r2
  FFF7CAFC  2027              beq.b   loc_FFF7CB23  ; XREF OUT: 0xFFF7CB23:loc_FFF7CB23
  FFF7CAFE  754E40            mov.l   #40h, r14 ; '@'
loc_FFF7CB01:
  ; XREF IN: 0xFFF7CB21(Code_Near_Jump)
  FFF7CB01  601E              sub     #1, r14
  FFF7CB03  6C11              shll    #1, r1
  FFF7CB05  7E52              rolc    r2
  FFF7CB07  2241              bgeu.b  loc_FFF7CB48  ; XREF OUT: 0xFFF7CB48:loc_FFF7CB48
  FFF7CB09  601E              sub     #1, r14
  FFF7CB0B  6C11              shll    #1, r1
  FFF7CB0D  7E52              rolc    r2
  FFF7CB0F  2239              bgeu.b  loc_FFF7CB48  ; XREF OUT: 0xFFF7CB48:loc_FFF7CB48
  FFF7CB11  601E              sub     #1, r14
  FFF7CB13  6C11              shll    #1, r1
  FFF7CB15  7E52              rolc    r2
  FFF7CB17  2231              bgeu.b  loc_FFF7CB48  ; XREF OUT: 0xFFF7CB48:loc_FFF7CB48
  FFF7CB19  601E              sub     #1, r14
  FFF7CB1B  6C11              shll    #1, r1
  FFF7CB1D  7E52              rolc    r2
  FFF7CB1F  2229              bgeu.b  loc_FFF7CB48  ; XREF OUT: 0xFFF7CB48:loc_FFF7CB48
  FFF7CB21  2EE0              bra.b   loc_FFF7CB01  ; XREF OUT: 0xFFF7CB01:loc_FFF7CB01
loc_FFF7CB23:
  ; XREF IN: 0xFFF7CAFC(Code_Near_Jump)
  FFF7CB23  6101              cmp     #0, r1
  FFF7CB25  2050              beq.b   loc_FFF7CB75  ; XREF OUT: 0xFFF7CB75:loc_FFF7CB75
  FFF7CB27  754E20            mov.l   #20h, r14 ; ' '
loc_FFF7CB2A:
  ; XREF IN: 0xFFF7CB42(Code_Near_Jump)
  FFF7CB2A  601E              sub     #1, r14
  FFF7CB2C  6C11              shll    #1, r1
  FFF7CB2E  2216              bgeu.b  loc_FFF7CB44  ; XREF OUT: 0xFFF7CB44:loc_FFF7CB44
  FFF7CB30  601E              sub     #1, r14
  FFF7CB32  6C11              shll    #1, r1
  FFF7CB34  2210              bgeu.b  loc_FFF7CB44  ; XREF OUT: 0xFFF7CB44:loc_FFF7CB44
  FFF7CB36  601E              sub     #1, r14
  FFF7CB38  6C11              shll    #1, r1
  FFF7CB3A  220A              bgeu.b  loc_FFF7CB44  ; XREF OUT: 0xFFF7CB44:loc_FFF7CB44
  FFF7CB3C  601E              sub     #1, r14
  FFF7CB3E  6C11              shll    #1, r1
  FFF7CB40  2204              bgeu.b  loc_FFF7CB44  ; XREF OUT: 0xFFF7CB44:loc_FFF7CB44
  FFF7CB42  2EE8              bra.b   loc_FFF7CB2A  ; XREF OUT: 0xFFF7CB2A:loc_FFF7CB2A
loc_FFF7CB44:
  ; XREF IN: 0xFFF7CB2E(Code_Near_Jump), 0xFFF7CB34(Code_Near_Jump), 0xFFF7CB3A(Code_Near_Jump), 0xFFF7CB40(Code_Near_Jump)
  FFF7CB44  EF12              mov.l   r1, r2
  FFF7CB46  6601              mov.l   #0, r1
loc_FFF7CB48:
  ; XREF IN: 0xFFF7CB07(Code_Near_Jump), 0xFFF7CB0F(Code_Near_Jump), 0xFFF7CB17(Code_Near_Jump), 0xFFF7CB1F(Code_Near_Jump)
  FFF7CB48  72E4FF03          add     #3FFh, r14, r4
  FFF7CB4C  FD78C10008        tst     #800h, r1
  FFF7CB51  2015              beq.b   loc_FFF7CB66  ; XREF OUT: 0xFFF7CB66:loc_FFF7CB66
  FFF7CB53  FD78C1FF17        tst     #17FFh, r1
  FFF7CB58  200E              beq.b   loc_FFF7CB66  ; XREF OUT: 0xFFF7CB66:loc_FFF7CB66
  FFF7CB5A  72110010          add     #1000h, r1, r1
  FFF7CB5E  2308              bltu.b  loc_FFF7CB66  ; XREF OUT: 0xFFF7CB66:loc_FFF7CB66
  FFF7CB60  6212              add     #1, r2
  FFF7CB62  FD742400          adc     #0, r4
loc_FFF7CB66:
  ; XREF IN: 0xFFF7CB51(Code_Near_Jump), 0xFFF7CB58(Code_Near_Jump), 0xFFF7CB5E(Code_Near_Jump)
  FFF7CB66  68C1              shlr    #0Ch, r1
  FFF7CB68  FDD42E            shll    #14h, r2, r14
  FFF7CB6B  57E1              or      r14, r1
  FFF7CB6D  68C2              shlr    #0Ch, r2
  FFF7CB6F  6D44              shll    #14h, r4
  FFF7CB71  5742              or      r4, r2
  FFF7CB73  5752              or      r5, r2
loc_FFF7CB75:
  ; XREF IN: 0xFFF7CB25(Code_Near_Jump)
  FFF7CB75  02                rts
