; ============================================================================
; Function: sub_FFF0346F
; Address:  0xFFF0346F - 0xFFF03484 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF108D9 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1DDB8 (sub_FFF1DD75) [Code_Near_Call]
;   <- 0xFFF1E415 (sub_FFF1E125) [Code_Near_Call]
; ============================================================================

sub_FFF0346F:
  ; XREF IN: 0xFFF108D9(Code_Near_Call), 0xFFF1DDB8(Code_Near_Call), 0xFFF1E415(Code_Near_Call)
  FFF0346F  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03475  B1C5              movu.b  6[r4], r5
  FFF03477  6601              mov.l   #0, r1
  FFF03479  6105              cmp     #0, r5
  FFF0347B  18                bne.s   loc_FFF03483  ; XREF OUT: 0xFFF03483:loc_FFF03483
  FFF0347C  B245              movu.b  8[r4], r5
  FFF0347E  6105              cmp     #0, r5
  FFF03480  13                beq.s   loc_FFF03483  ; XREF OUT: 0xFFF03483:loc_FFF03483
  FFF03481  6611              mov.l   #1, r1
loc_FFF03483:
  ; XREF IN: 0xFFF0347B(Code_Near_Jump), 0xFFF03480(Code_Near_Jump)
  FFF03483  02                rts
