; ============================================================================
; Function: sub_13970
; Address:  0x00013970 - 0x000139B7 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B65 (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00010000 (sub_10000) [Code_Near_Call]
; ============================================================================

sub_13970:
  ; XREF IN: 0x00015B65(Code_Near_Call)
  00013970  5066              psh     T2
  00013972  3C39              mov     #3, AR1
  00013974  A63100402D        mov     *(#word_805A), T2  ; XREF OUT: 0x0000805A:word_805A
  00013979  126494            cmpu    T2 < AR1, TC1
  0001397C  21                || nop
  0001397D  3C06              mov     #0, T2
  0001397F  9EF4              xccpart !TC1
  00013981  7DFFFF06          and     #0FFFFh, T2, AC0
  00013985  104502            sfts    AC0, #2, AC1
  00013988  104303            add     AC0 << #3, AC1
  0001398B  7A00000A          mov     #0 << #16, AC0
  0001398F  7E400900          or      #4009h, AC0, AC0
  00013993  2410              add     AC1, AC0
  00013995  9008              mov     AC0, XAR0
  00013997  6C010000          call    sub_10000  ; XREF OUT: 0x00010000:sub_10000
  0001399B  3C39              mov     #3, AR1
  0001399D  4016              add     #1, T2
  0001399F  126494            cmpu    T2 < AR1, TC1
  000139A2  21                || nop
  000139A3  3C06              mov     #0, T2
  000139A5  9EF4              xccpart !TC1
  000139A7  C63100402D        mov     T2, *(#word_805A)  ; XREF OUT: 0x0000805A:word_805A
  000139AC  F5310010004570    or      #10h, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  000139B3  5062              pop     T2
  000139B5  4804              ret
