; ============================================================================
; Function: sub_13B7A
; Address:  0x00013B7A - 0x00013BBC (size=66 bytes, chunks=1)
; Callers (3):
;   <- 0x00015994 (sub_157E1) [Code_Near_Call]
;   <- 0x000159C7 (sub_157E1) [Code_Near_Call]
;   <- 0x00015B26 (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_13B7A:
  ; XREF IN: 0x00015994(Code_Near_Call), 0x000159C7(Code_Near_Call), 0x00015B26(Code_Near_Call)
  00013B7A  3C8A              mov     #8, AR2
  00013B7C  A931004569        mov     *(#word_8AD2), AR1  ; XREF OUT: 0x00008AD2:word_8AD2
  00013B81  1294A4            cmpu    AR1 < AR2, TC1
  00013B84  21                || nop
  00013B85  3C09              mov     #0, AR1
  00013B87  9EF4              xccpart !TC1
  00013B89  7DFFFF09          and     #0FFFFh, AR1, AC0
  00013B8D  104501            sfts    AC0, #1, AC1
  00013B90  104302            add     AC0 << #2, AC1
  00013B93  7A00000A          mov     #0 << #16, AC0
  00013B97  7E453900          or      #4539h, AC0, AC0
  00013B9B  2410              add     AC1, AC0
  00013B9D  900B              mov     AC0, XAR3
  00013B9F  4C05              rpt     #5
  00013BA1  800594            mov     *AR0+, *AR3+
  00013BA4  4019              add     #1, AR1
  00013BA6  1294A4            cmpu    AR1 < AR2, TC1
  00013BA9  21                || nop
  00013BAA  3C09              mov     #0, AR1
  00013BAC  9EF4              xccpart !TC1
  00013BAE  C931004569        mov     AR1, *(#word_8AD2)  ; XREF OUT: 0x00008AD2:word_8AD2
  00013BB3  F5310080004570    or      #80h, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013BBA  4804              ret
