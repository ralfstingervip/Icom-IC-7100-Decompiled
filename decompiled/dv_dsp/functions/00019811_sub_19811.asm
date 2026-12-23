; ============================================================================
; Function: sub_19811
; Address:  0x00019811 - 0x00019883 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0x00010145 (sub_10133) [Code_Near_Call]
; ============================================================================

sub_19811:
  ; XREF IN: 0x00010145(Code_Near_Call)
  00019811  108700            sftl    AC0, #0, AC2
  00019814  120814            cmpu    AC0 >= AC1, TC1
  00019817  102820            exp     AC2, T2
  0001981A  5166              || psh T2
  0001981C  109700            sftl    AC1, #0, AC2
  0001981F  102810            exp     AC2, T1
  00019822  21                || nop
  00019823  2665              sub     T2, T1
  00019825  047457            bcc     loc_1987F, !TC1  ; XREF OUT: 0x0001987F:loc_1987F
  00019828  6290              bcc     loc_1982F, AC0 != #0  ; XREF OUT: 0x0001982F:loc_1982F
  0001982A  3C00              mov     #0, AC0
  0001982C  060050            b       loc_1987F  ; XREF OUT: 0x0001987F:loc_1987F
loc_1982F:
  ; XREF IN: 0x00019828(Code_Near_Jump)
  0001982F  3C00              mov     #0, AC0
  00019831  9E81              xccpart AC1 == #0
  00019833  040149            bcc     loc_1987F, AC1 == #0  ; XREF OUT: 0x0001987F:loc_1987F
  00019836  3E19              mov     #-1, AR1
  00019838  126C90            cmp     T2 != AR1, TC1
  0001983B  21                || nop
  0001983C  5C54              sftl    AC1, T1
  0001983E  046415            bcc     loc_19856, TC1  ; XREF OUT: 0x00019856:loc_19856
  00019841  120414            cmpu    AC0 < AC1, TC1
  00019844  2610              sub     AC1, AC0
  00019846  9EF4              xccpart !TC1
  00019848  5011              sftl    AC1, #-1
  0001984A  9EF4              xccpart !TC1
  0001984C  5011              sftl    AC1, #-1
  0001984E  9EE4              xccpart TC1
  00019850  2610              sub     AC1, AC0
  00019852  9EE4              xccpart TC1
  00019854  4A02              b       loc_19858  ; XREF OUT: 0x00019858:loc_19858
loc_19856:
  ; XREF IN: 0x0001983E(Code_Near_Jump)
  00019856  4015              add     #1, T1
loc_19858:
  ; XREF IN: 0x00019854(Code_Near_Jump)
  00019858  043520            bcc     loc_1987B, T1 <= #0  ; XREF OUT: 0x0001987B:loc_1987B
  0001985B  7C000195          sub     #1, T1, AR1
  0001985F  529E              mov     AR1, BRC0
  00019861  4A95              rptblocal loc_19878  ; XREF OUT: 0x00019878:loc_19878
  00019863  120414            cmpu    AC0 < AC1, TC1
  00019866  3D09              || mov #0, AR1
  00019868  3C19              mov     #1, AR1
  0001986A  9EF4              xccpart !TC1
  0001986C  120414            cmpu    AC0 < AC1, TC1
  0001986F  2292              mov     AR1, AC2
  00019871  2610              sub     AC1, AC0
  00019873  9EF4              xccpart !TC1
  00019875  108101            or      AC0 << #1, AC2
loc_19878:
  ; XREF IN: 0x00019861(Data_Informational)
  00019878  1A0002            or      #0, AC2, AC0
loc_1987B:
  ; XREF IN: 0x00019858(Code_Near_Jump)
  0001987B  3455              neg     T1
  0001987D  5C04              sftl    AC0, T1
loc_1987F:
  ; XREF IN: 0x00019825(Code_Near_Jump), 0x0001982C(Code_Near_Jump), 0x00019833(Code_Near_Jump)
  0001987F  5062              pop     T2
  00019881  4804              ret
