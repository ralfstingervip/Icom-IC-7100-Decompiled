; ============================================================================
; Function: sub_13A3D
; Address:  0x00013A3D - 0x00013A84 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B99 (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x000100F3 (sub_100F3) [Code_Near_Call]
; ============================================================================

sub_13A3D:
  ; XREF IN: 0x00015B99(Code_Near_Call)
  00013A3D  5066              psh     T2
  00013A3F  3C39              mov     #3, AR1
  00013A41  A63100402D        mov     *(#word_805A), T2  ; XREF OUT: 0x0000805A:word_805A
  00013A46  126494            cmpu    T2 < AR1, TC1
  00013A49  21                || nop
  00013A4A  3C06              mov     #0, T2
  00013A4C  9EF4              xccpart !TC1
  00013A4E  7DFFFF06          and     #0FFFFh, T2, AC0
  00013A52  104502            sfts    AC0, #2, AC1
  00013A55  104303            add     AC0 << #3, AC1
  00013A58  7A00000A          mov     #0 << #16, AC0
  00013A5C  7E400900          or      #4009h, AC0, AC0
  00013A60  2410              add     AC1, AC0
  00013A62  9008              mov     AC0, XAR0
  00013A64  6C0100F3          call    sub_100F3  ; XREF OUT: 0x000100F3:sub_100F3
  00013A68  3C39              mov     #3, AR1
  00013A6A  4016              add     #1, T2
  00013A6C  126494            cmpu    T2 < AR1, TC1
  00013A6F  21                || nop
  00013A70  3C06              mov     #0, T2
  00013A72  9EF4              xccpart !TC1
  00013A74  C63100402D        mov     T2, *(#word_805A)  ; XREF OUT: 0x0000805A:word_805A
  00013A79  F5310100004570    or      #100h, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013A80  5062              pop     T2
  00013A82  4804              ret
