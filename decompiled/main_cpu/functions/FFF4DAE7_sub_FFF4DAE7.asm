; ============================================================================
; Function: sub_FFF4DAE7
; Address:  0xFFF4DAE7 - 0xFFF4DB15 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37A99 (sub_FFF37A7E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Call]
; ============================================================================

sub_FFF4DAE7:
  ; XREF IN: 0xFFF37A99(Code_Near_Call)
  FFF4DAE7  6E67              pushm   r6-r7
  FFF4DAE9  051C9900          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4DAED  EF17              mov.l   r1, r7
  FFF4DAEF  053CCD00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4DAF3  6606              mov.l   #0, r6
  FFF4DAF5  6101              cmp     #0, r1
  FFF4DAF7  2117              bne.b   loc_FFF4DB0E  ; XREF OUT: 0xFFF4DB0E:loc_FFF4DB0E
  FFF4DAF9  05B69600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4DAFD  6111              cmp     #1, r1
  FFF4DAFF  210F              bne.b   loc_FFF4DB0E  ; XREF OUT: 0xFFF4DB0E:loc_FFF4DB0E
  FFF4DB01  05DC9800          bsr.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF4DB05  6101              cmp     #0, r1
  FFF4DB07  17                beq.s   loc_FFF4DB0E  ; XREF OUT: 0xFFF4DB0E:loc_FFF4DB0E
  FFF4DB08  6117              cmp     #1, r7
  FFF4DB0A  16                beq.s   loc_FFF4DB10  ; XREF OUT: 0xFFF4DB10:loc_FFF4DB10
  FFF4DB0B  6107              cmp     #0, r7
  FFF4DB0D  13                beq.s   loc_FFF4DB10  ; XREF OUT: 0xFFF4DB10:loc_FFF4DB10
loc_FFF4DB0E:
  ; XREF IN: 0xFFF4DAF7(Code_Near_Jump), 0xFFF4DAFF(Code_Near_Jump), 0xFFF4DB07(Code_Near_Jump)
  FFF4DB0E  6616              mov.l   #1, r6
loc_FFF4DB10:
  ; XREF IN: 0xFFF4DB0A(Code_Near_Jump), 0xFFF4DB0D(Code_Near_Jump)
  FFF4DB10  EF61              mov.l   r6, r1
  FFF4DB12  3F6702            rtsd    #8, r6-r7
