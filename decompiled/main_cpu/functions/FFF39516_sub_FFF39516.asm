; ============================================================================
; Function: sub_FFF39516
; Address:  0xFFF39516 - 0xFFF3953F (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28CCB (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28ED4 (sub_FFF28ED0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3953F (sub_FFF3953F) [Code_Near_Call]
; ============================================================================

sub_FFF39516:
  ; XREF IN: 0xFFF28CCB(Code_Near_Call), 0xFFF28ED4(Code_Near_Call)
  FFF39516  FB420ED90000      mov.l   #byte_D90E, r4  ; XREF OUT: 0x0000D90E:byte_D90E
  FFF3951C  5845              movu.b  [r4], r5
  FFF3951E  6105              cmp     #0, r5
  FFF39520  201E              beq.b   loc_FFF3953E  ; XREF OUT: 0xFFF3953E:loc_FFF3953E
  FFF39522  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF39527  F5504F            btst    #0, 4Fh[r5].b
  FFF3952A  FCDB42            scgeu.l r4
  FFF3952D  2011              beq.b   loc_FFF3953E  ; XREF OUT: 0xFFF3953E:loc_FFF3953E
  FFF3952F  F1584F            bclr    #0, 4Fh[r5].b
  FFF39532  390D00            bsr.w   sub_FFF3953F  ; XREF OUT: 0xFFF3953F:sub_FFF3953F
  FFF39535  FB42F4360000      mov.l   #byte_36F4, r4  ; XREF OUT: 0x000036F4:byte_36F4
  FFF3953B  F84500            mov.w   #0, [r4]
loc_FFF3953E:
  ; XREF IN: 0xFFF39520(Code_Near_Jump), 0xFFF3952D(Code_Near_Jump)
  FFF3953E  02                rts
