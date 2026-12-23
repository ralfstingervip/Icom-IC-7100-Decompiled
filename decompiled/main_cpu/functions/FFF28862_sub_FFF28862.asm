; ============================================================================
; Function: sub_FFF28862
; Address:  0xFFF28862 - 0xFFF28898 (size=54 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF11C44 (sub_FFF11C20) [Code_Near_Call]
;   <- 0xFFF30265 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30463 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF3069F (sub_FFF30325) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
;   -> 0xFFF1AAE9 (sub_FFF1AAE9) [Code_Near_Call]
; ============================================================================

sub_FFF28862:
  ; XREF IN: 0xFFF11C44(Code_Near_Call), 0xFFF30265(Code_Near_Call), 0xFFF30463(Code_Near_Call), 0xFFF3069F(Code_Near_Call)
  FFF28862  6E68              pushm   r6-r8
  FFF28864  EF17              mov.l   r1, r7
  FFF28866  EF28              mov.l   r2, r8
  FFF28868  052B1300          bsr.a   sub_FFF29B93  ; XREF OUT: 0xFFF29B93:sub_FFF29B93
  FFF2886C  FB62F180F9FF      mov.l   #unk_FFF980F1, r6  ; XREF OUT: 0xFFF980F1:unk_FFF980F1
  FFF28872  6101              cmp     #0, r1
  FFF28874  17                beq.s   loc_FFF2887B  ; XREF OUT: 0xFFF2887B:loc_FFF2887B
  FFF28875  FB62D180F9FF      mov.l   #unk_FFF980D1, r6  ; XREF OUT: 0xFFF980D1:unk_FFF980D1
loc_FFF2887B:
  ; XREF IN: 0xFFF28874(Code_Near_Jump), 0xFFF28893(Code_Near_Jump)
  FFF2887B  5B88              movu.b  r8, r8
  FFF2887D  6108              cmp     #0, r8
  FFF2887F  2016              beq.b   loc_FFF28895  ; XREF OUT: 0xFFF28895:loc_FFF28895
  FFF28881  5872              movu.b  [r7], r2
  FFF28883  EF61              mov.l   r6, r1
  FFF28885  056422FF          bsr.a   sub_FFF1AAE9  ; XREF OUT: 0xFFF1AAE9:sub_FFF1AAE9
  FFF28889  6018              sub     #1, r8
  FFF2888B  6101              cmp     #0, r1
  FFF2888D  1C                bne.s   loc_FFF28891  ; XREF OUT: 0xFFF28891:loc_FFF28891
  FFF2888E  F8745F            mov.b   #5Fh, [r7] ; '_'
loc_FFF28891:
  ; XREF IN: 0xFFF2888D(Code_Near_Jump)
  FFF28891  6217              add     #1, r7
  FFF28893  2EE8              bra.b   loc_FFF2887B  ; XREF OUT: 0xFFF2887B:loc_FFF2887B
loc_FFF28895:
  ; XREF IN: 0xFFF2887F(Code_Near_Jump)
  FFF28895  3F6803            rtsd    #0Ch, r6-r8
