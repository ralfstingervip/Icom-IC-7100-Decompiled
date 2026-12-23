; ============================================================================
; Function: sub_FFF3A8D3
; Address:  0xFFF3A8D3 - 0xFFF3A8FA (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36A02 (sub_FFF3698E) [Code_Near_Call]
; ============================================================================

sub_FFF3A8D3:
  ; XREF IN: 0xFFF36A02(Code_Near_Call)
  FFF3A8D3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A8D9  6601              mov.l   #0, r1
  FFF3A8DB  F55732            btst    #7, 32h[r5].b
  FFF3A8DE  201B              beq.b   loc_FFF3A8F9  ; XREF OUT: 0xFFF3A8F9:loc_FFF3A8F9
  FFF3A8E0  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF3A8E6  5845              movu.b  [r4], r5
  FFF3A8E8  6105              cmp     #0, r5
  FFF3A8EA  210F              bne.b   loc_FFF3A8F9  ; XREF OUT: 0xFFF3A8F9:loc_FFF3A8F9
  FFF3A8EC  FB4288080000      mov.l   #byte_888, r4  ; XREF OUT: 0x00000888:byte_888
  FFF3A8F2  B3CD              movu.b  0Fh[r4], r5
  FFF3A8F4  6105              cmp     #0, r5
  FFF3A8F6  1B                bne.s   loc_FFF3A8F9  ; XREF OUT: 0xFFF3A8F9:loc_FFF3A8F9
  FFF3A8F7  6611              mov.l   #1, r1
loc_FFF3A8F9:
  ; XREF IN: 0xFFF3A8DE(Code_Near_Jump), 0xFFF3A8EA(Code_Near_Jump), 0xFFF3A8F6(Code_Near_Jump)
  FFF3A8F9  02                rts
