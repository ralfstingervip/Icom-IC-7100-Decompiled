; ============================================================================
; Function: sub_FFF11039
; Address:  0xFFF11039 - 0xFFF1104E (size=21 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF11088 (sub_FFF1104E) [Code_Near_Call]
;   <- 0xFFF1117C (sub_FFF1117C) [Code_Near_Call]
;   <- 0xFFF111CA (sub_FFF111CA) [Code_Near_Call]
;   <- 0xFFF3499B (sub_FFF34991) [Code_Near_Call]
;   <- 0xFFF349C8 (sub_FFF349BE) [Code_Near_Call]
;   <- 0xFFF34A08 (sub_FFF34A04) [Code_Near_Call]
;   <- 0xFFF34A2D (sub_FFF34A29) [Code_Near_Call]
; ============================================================================

sub_FFF11039:
  ; XREF IN: 0xFFF11088(Code_Near_Call), 0xFFF1117C(Code_Near_Call), 0xFFF111CA(Code_Near_Call), 0xFFF3499B(Code_Near_Call), 0xFFF349C8(Code_Near_Call), 0xFFF34A08(Code_Near_Call), 0xFFF34A2D(Code_Near_Call)
  FFF11039  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF1103F  F14F05            bclr    #7, 5[r4].b
  FFF11042  6605              mov.l   #0, r5
  FFF11044  C345              mov.b   r5, [r4]
  FFF11046  A0C5              mov.l   r5, 8[r4]
  FFF11048  A0CD              mov.l   r5, 0Ch[r4]
  FFF1104A  F14E05            bclr    #6, 5[r4].b
  FFF1104D  02                rts
