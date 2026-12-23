; ============================================================================
; Function: sub_FFF29B50
; Address:  0xFFF29B50 - 0xFFF29B69 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF069E0 (sub_FFF0698B) [Code_Near_Call]
;   <- 0xFFF06A68 (sub_FFF06A43) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29B50:
  ; XREF IN: 0xFFF069E0(Code_Near_Call), 0xFFF06A68(Code_Near_Call)
  FFF29B50  7EA6              push.l  r6
  FFF29B52  EF16              mov.l   r1, r6
  FFF29B54  391500            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29B57  6371              mul     #7, r1
  FFF29B59  5B66              movu.b  r6, r6
  FFF29B5B  4B61              add     r6, r1
  FFF29B5D  FB4214C2F9FF      mov.l   #unk_FFF9C214, r4  ; XREF OUT: 0xFFF9C214:unk_FFF9C214
  FFF29B63  FEC141            movu.b  [r1, r4], r1
  FFF29B66  3F6601            rtsd    #4, r6-r6
