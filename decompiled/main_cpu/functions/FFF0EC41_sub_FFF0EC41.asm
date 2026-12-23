; ============================================================================
; Function: sub_FFF0EC41
; Address:  0xFFF0EC41 - 0xFFF0EC55 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F278 (sub_FFF0F26C) [Code_Near_Call]
;   <- 0xFFF0F2E6 (sub_FFF0F289) [Code_Near_Call]
; ============================================================================

sub_FFF0EC41:
  ; XREF IN: 0xFFF0F278(Code_Near_Call), 0xFFF0F2E6(Code_Near_Call)
  FFF0EC41  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0EC47  B04D              movu.b  1[r4], r5
  FFF0EC49  6105              cmp     #0, r5
  FFF0EC4B  15                beq.s   loc_FFF0EC50  ; XREF OUT: 0xFFF0EC50:loc_FFF0EC50
  FFF0EC4C  6135              cmp     #3, r5
  FFF0EC4E  2906              blt.b   loc_FFF0EC54  ; XREF OUT: 0xFFF0EC54:loc_FFF0EC54
loc_FFF0EC50:
  ; XREF IN: 0xFFF0EC4B(Code_Near_Jump)
  FFF0EC50  F04E              bclr    #6, [r4].b
  FFF0EC52  F047              bset    #7, [r4].b
loc_FFF0EC54:
  ; XREF IN: 0xFFF0EC4E(Code_Near_Jump)
  FFF0EC54  02                rts
