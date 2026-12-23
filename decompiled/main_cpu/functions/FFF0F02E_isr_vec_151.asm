; ============================================================================
; Function: isr_vec_151
; Address:  0xFFF0F02E - 0xFFF0F04D (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0025C (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_151:
  ; XREF IN: 0xFFF0025C(Code_Near_Jump)
  FFF0F02E  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0F033  F15897            bclr    #0, 97h[r5].b
  FFF0F036  FB42078D0000      mov.l   #byte_8D07, r4  ; XREF OUT: 0x00008D07:byte_8D07
  FFF0F03C  5845              movu.b  [r4], r5
  FFF0F03E  6115              cmp     #1, r5
  FFF0F040  200C              beq.b   loc_FFF0F04C  ; XREF OUT: 0xFFF0F04C:loc_FFF0F04C
  FFF0F042  FB420C040000      mov.l   #byte_40C, r4  ; XREF OUT: 0x0000040C:byte_40C
  FFF0F048  EC45              mov.l   [r4], r5
  FFF0F04A  7F05              jmp     r5
loc_FFF0F04C:
  ; XREF IN: 0xFFF0F040(Code_Near_Jump)
  FFF0F04C  02                rts
