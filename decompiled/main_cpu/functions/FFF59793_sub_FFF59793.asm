; ============================================================================
; Function: sub_FFF59793
; Address:  0xFFF59793 - 0xFFF597C0 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF597D9 (sub_FFF597C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF59793:
  ; XREF IN: 0xFFF597D9(Code_Near_Call)
  FFF59793  7EA6              push.l  r6
  FFF59795  7100EC            add     #-14h, sp, sp
  FFF59798  EF26              mov.l   r2, r6
  FFF5979A  C303              mov.b   r3, 14h+var_14[sp]
  FFF5979C  3C0100            mov.b   #0, 14h+var_13[sp]
  FFF5979F  3C0201            mov.b   #1, 14h+var_12[sp]
  FFF597A2  3C0403            mov.b   #3, 14h+var_10[sp]
  FFF597A5  9102              mov.w   r2, 14h+var_C[sp]
  FFF597A7  A089              mov.l   r1, 14h+var_8[sp]
  FFF597A9  EF01              mov.l   sp, r1
  FFF597AB  05BD6FFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF597AF  5F62              movu.w  r6, r2
  FFF597B1  FB12D6640000      mov.l   #byte_64D6, r1  ; XREF OUT: 0x000064D6:byte_64D6
  FFF597B7  6603              mov.l   #0, r3
  FFF597B9  05E712FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF597BD  3F6606            rtsd    #18h, r6-r6
