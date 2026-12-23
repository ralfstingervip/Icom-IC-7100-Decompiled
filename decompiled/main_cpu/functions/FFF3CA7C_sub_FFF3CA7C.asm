; ============================================================================
; Function: sub_FFF3CA7C
; Address:  0xFFF3CA7C - 0xFFF3CA85 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2C620 (sub_FFF2C5E3) [Code_Near_Call]
;   <- 0xFFF2C6A6 (sub_FFF2C6C0) [Code_Near_Call]
;   <- 0xFFF2C6D6 (sub_FFF2C6CC) [Code_Near_Call]
; ============================================================================

sub_FFF3CA7C:
  ; XREF IN: 0xFFF2C620(Code_Near_Call), 0xFFF2C6A6(Code_Near_Call), 0xFFF2C6D6(Code_Near_Call), 0xFFF85B9C(Data_Offset)
  FFF3CA7C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CA82  F057              bset    #7, [r5].b
  FFF3CA84  02                rts
