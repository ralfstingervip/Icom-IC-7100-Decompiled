; ============================================================================
; Function: sub_FFF4DB15
; Address:  0xFFF4DB15 - 0xFFF4DB38 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37AA3 (sub_FFF37A7E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
; ============================================================================

sub_FFF4DB15:
  ; XREF IN: 0xFFF37AA3(Code_Near_Call)
  FFF4DB15  6E67              pushm   r6-r7
  FFF4DB17  05989600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4DB1B  6607              mov.l   #0, r7
  FFF4DB1D  6111              cmp     #1, r1
  FFF4DB1F  2114              bne.b   loc_FFF4DB33  ; XREF OUT: 0xFFF4DB33:loc_FFF4DB33
  FFF4DB21  05E49800          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4DB25  EF16              mov.l   r1, r6
  FFF4DB27  0504CD00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4DB2B  6101              cmp     #0, r1
  FFF4DB2D  1C                bne.s   loc_FFF4DB31  ; XREF OUT: 0xFFF4DB31:loc_FFF4DB31
  FFF4DB2E  6116              cmp     #1, r6
  FFF4DB30  13                beq.s   loc_FFF4DB33  ; XREF OUT: 0xFFF4DB33:loc_FFF4DB33
loc_FFF4DB31:
  ; XREF IN: 0xFFF4DB2D(Code_Near_Jump)
  FFF4DB31  6617              mov.l   #1, r7
loc_FFF4DB33:
  ; XREF IN: 0xFFF4DB1F(Code_Near_Jump), 0xFFF4DB30(Code_Near_Jump)
  FFF4DB33  EF71              mov.l   r7, r1
  FFF4DB35  3F6702            rtsd    #8, r6-r7
