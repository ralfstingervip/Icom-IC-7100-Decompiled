; ============================================================================
; Function: sub_1169A
; Address:  0x0001169A - 0x000116BE (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x000116DB (sub_116BE) [Code_Near_Call]
; ============================================================================

sub_1169A:
  ; XREF IN: 0x000116DB(Code_Near_Call)
  0001169A  A23100479B        mov     *(#word_8F36), AC2  ; XREF OUT: 0x00008F36:word_8F36
  0001169F  7A00000A          mov     #0 << #16, AC0
  000116A3  2D24              || xor AC2, T0
  000116A5  7E4E4A00          or      #4E4Ah, AC0, AC0
  000116A9  18FF14            and     #0FFh, T0, AC1
  000116AC  2410              add     AC1, AC0
  000116AE  900B              mov     AC0, XAR3
  000116B0  76FF0092          bfxtr   #0FF00h, AC2, AR1
  000116B4  DB6199            xor     *AR3, AR1, AR1
  000116B7  C93100479B        mov     AR1, *(#word_8F36)  ; XREF OUT: 0x00008F36:word_8F36
  000116BC  4804              ret
