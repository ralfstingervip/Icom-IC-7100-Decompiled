; ============================================================================
; Function: sub_EB8A
; Address:  0x0000EB8A - 0x0000EBAF (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ECA6 (sub_EBAF) [Code_Near_Call]
; ============================================================================

sub_EB8A:
  ; XREF IN: 0x0000ECA6(Code_Near_Call)
  0000EB8A  2240              mov     T0, AC0
  0000EB8C  EC31BE002B07      amar    *(#word_560E), XAR3  ; XREF OUT: 0x0000560E:word_560E
  0000EB92  76FF0090          bfxtr   #0FF00h, AC0, AR1
  0000EB96  C96D0060          mov     AR1, *AR3(#60h)
  0000EB9A  18FF00            and     #0FFh, AC0, AC0
  0000EB9D  C06D0061          mov     AC0, *AR3(#61h)
  0000EBA1  A96D010C          mov     *AR3(#10Ch), AR1
  0000EBA5  EC1C90            bset    @0Eh, AR1
  0000EBA8  C931002C13        mov     AR1, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000EBAD  4804              ret
