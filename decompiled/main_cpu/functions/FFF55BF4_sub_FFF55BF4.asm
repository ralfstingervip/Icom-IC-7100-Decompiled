; ============================================================================
; Function: sub_FFF55BF4
; Address:  0xFFF55BF4 - 0xFFF55C27 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B2AA (sub_FFF3B27E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55CB0 (sub_FFF55CB0) [Code_Near_Call]
; ============================================================================

sub_FFF55BF4:
  ; XREF IN: 0xFFF3B2AA(Code_Near_Call)
  FFF55BF4  6E67              pushm   r6-r7
  FFF55BF6  EF17              mov.l   r1, r7
  FFF55BF8  39A3FC            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55BFB  6606              mov.l   #0, r6
  FFF55BFD  6111              cmp     #1, r1
  FFF55BFF  16                beq.s   loc_FFF55C05  ; XREF OUT: 0xFFF55C05:loc_FFF55C05
  FFF55C00  6161              cmp     #6, r1
  FFF55C02  17                beq.s   loc_FFF55C09  ; XREF OUT: 0xFFF55C09:loc_FFF55C09
  FFF55C03  2E1F              bra.b   loc_FFF55C22  ; XREF OUT: 0xFFF55C22:loc_FFF55C22
loc_FFF55C05:
  ; XREF IN: 0xFFF55BFF(Code_Near_Jump)
  FFF55C05  EF76              mov.l   r7, r6
  FFF55C07  2E1B              bra.b   loc_FFF55C22  ; XREF OUT: 0xFFF55C22:loc_FFF55C22
loc_FFF55C09:
  ; XREF IN: 0xFFF55C02(Code_Near_Jump), 0xFFF55C19(Code_Near_Jump)
  FFF55C09  5B71              movu.b  r7, r1
  FFF55C0B  39A500            bsr.w   sub_FFF55CB0  ; XREF OUT: 0xFFF55CB0:sub_FFF55CB0
  FFF55C0E  6101              cmp     #0, r1
  FFF55C10  1B                bne.s   loc_FFF55C13  ; XREF OUT: 0xFFF55C13:loc_FFF55C13
  FFF55C11  6216              add     #1, r6
loc_FFF55C13:
  ; XREF IN: 0xFFF55C10(Code_Near_Jump)
  FFF55C13  5B75              movu.b  r7, r5
  FFF55C15  6017              sub     #1, r7
  FFF55C17  6105              cmp     #0, r5
  FFF55C19  21F0              bne.b   loc_FFF55C09  ; XREF OUT: 0xFFF55C09:loc_FFF55C09
  FFF55C1B  5B66              movu.b  r6, r6
  FFF55C1D  6106              cmp     #0, r6
  FFF55C1F  13                beq.s   loc_FFF55C22  ; XREF OUT: 0xFFF55C22:loc_FFF55C22
  FFF55C20  6016              sub     #1, r6
loc_FFF55C22:
  ; XREF IN: 0xFFF55C03(Code_Near_Jump), 0xFFF55C07(Code_Near_Jump), 0xFFF55C1F(Code_Near_Jump)
  FFF55C22  5B61              movu.b  r6, r1
  FFF55C24  3F6702            rtsd    #8, r6-r7
