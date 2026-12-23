; ============================================================================
; Function: sub_FFF0A067
; Address:  0xFFF0A067 - 0xFFF0A07C (size=21 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF108B7 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10E5C (sub_FFF10DEE) [Code_Near_Call]
;   <- 0xFFF1E197 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E25C (sub_FFF1E125) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0A053 (sub_FFF0A053) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF0A067:
  ; XREF IN: 0xFFF108B7(Code_Near_Call), 0xFFF10E5C(Code_Near_Call), 0xFFF1E197(Code_Near_Call), 0xFFF1E25C(Code_Near_Call)
  FFF0A067  7EA6              push.l  r6
  FFF0A069  39EAFF            bsr.w   sub_FFF0A053  ; XREF OUT: 0xFFF0A053:sub_FFF0A053
  FFF0A06C  EF16              mov.l   r1, r6
  FFF0A06E  6101              cmp     #0, r1
  FFF0A070  17                beq.s   loc_FFF0A077  ; XREF OUT: 0xFFF0A077:loc_FFF0A077
  FFF0A071  6621              mov.l   #2, r1
  FFF0A073  055DBBFF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0A077:
  ; XREF IN: 0xFFF0A070(Code_Near_Jump)
  FFF0A077  EF61              mov.l   r6, r1
  FFF0A079  3F6601            rtsd    #4, r6-r6
