; ============================================================================
; Function: sub_FFF64753
; Address:  0xFFF64753 - 0xFFF64771 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF646EB (sub_FFF646A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF628A3 (sub_FFF628A3) [Code_Near_Call]
; ============================================================================

sub_FFF64753:
  ; XREF IN: 0xFFF646EB(Code_Near_Call)
  FFF64753  7EA6              push.l  r6
  FFF64755  FB4286180100      mov.l   #byte_11886, r4  ; XREF OUT: 0x00011886:byte_11886
  FFF6475B  5845              movu.b  [r4], r5
  FFF6475D  EF16              mov.l   r1, r6
  FFF6475F  6105              cmp     #0, r5
  FFF64761  200D              beq.b   loc_FFF6476E  ; XREF OUT: 0xFFF6476E:loc_FFF6476E
  FFF64763  F84400            mov.b   #0, [r4]
  FFF64766  EC61              mov.l   [r6], r1
  FFF64768  393BE1            bsr.w   sub_FFF628A3  ; XREF OUT: 0xFFF628A3:sub_FFF628A3
  FFF6476B  F86600            mov.l   #0, [r6]
loc_FFF6476E:
  ; XREF IN: 0xFFF64761(Code_Near_Jump)
  FFF6476E  3F6601            rtsd    #4, r6-r6
