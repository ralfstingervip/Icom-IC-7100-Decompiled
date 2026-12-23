; ============================================================================
; Function: sub_FFF06B44
; Address:  0xFFF06B44 - 0xFFF06B54 (size=16 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06AD0 (sub_FFF06AB2) [Code_Near_Call]
;   <- 0xFFF08AD9 (sub_FFF08AAF) [Code_Near_Call]
;   <- 0xFFF3FC6A (sub_FFF0D4AC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4F2 (sub_FFF0E4F2) [Code_Near_Call]
; ============================================================================

sub_FFF06B44:
  ; XREF IN: 0xFFF06AD0(Code_Near_Call), 0xFFF08AD9(Code_Near_Call), 0xFFF3FC6A(Code_Near_Call)
  FFF06B44  FB228050F8FF      mov.l   #unk_FFF85080, r2  ; XREF OUT: 0xFFF85080:unk_FFF85080
  FFF06B4A  05A87900          bsr.a   sub_FFF0E4F2  ; XREF OUT: 0xFFF0E4F2:sub_FFF0E4F2
  FFF06B4E  7C71              btst    #7, r1
  FFF06B50  13                beq.s   loc_FFF06B53  ; XREF OUT: 0xFFF06B53:loc_FFF06B53
  FFF06B51  66C1              mov.l   #0Ch, r1
loc_FFF06B53:
  ; XREF IN: 0xFFF06B50(Code_Near_Jump)
  FFF06B53  02                rts
