; ============================================================================
; Function: sub_FFF556B8
; Address:  0xFFF556B8 - 0xFFF55713 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38790 (sub_FFF3878C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF5B651 (sub_FFF5B651) [Code_Near_Call]
;   -> 0xFFF55CB0 (sub_FFF55CB0) [Code_Near_Call]
;   -> 0xFFF55093 (sub_FFF55093) [Code_Near_Call]
;   -> 0xFFF3B28F (sub_FFF3B27E) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF55CC7 (sub_FFF55CC7) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   -> 0xFFF3B2DB (sub_FFF3B2CC) [Code_Near_Call]
; ============================================================================

sub_FFF556B8:
  ; XREF IN: 0xFFF38790(Code_Near_Call)
  FFF556B8  6E67              pushm   r6-r7
  FFF556BA  39E101            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF556BD  FB721AF20000      mov.l   #byte_F21A, r7  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF556C3  EF16              mov.l   r1, r6
  FFF556C5  B079              movu.b  1[r7], r1
  FFF556C7  058A5F00          bsr.a   sub_FFF5B651  ; XREF OUT: 0xFFF5B651:sub_FFF5B651
  FFF556CB  3C7200            mov.b   #0, 2[r7]
  FFF556CE  6166              cmp     #6, r6
  FFF556D0  2122              bne.b   loc_FFF556F2  ; XREF OUT: 0xFFF556F2:loc_FFF556F2
  FFF556D2  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF556D8  B05E              movu.b  1[r5], r6
  FFF556DA  0B                bra.s   loc_FFF556DD  ; XREF OUT: 0xFFF556DD:loc_FFF556DD
loc_FFF556DB:
  ; XREF IN: 0xFFF556E4(Code_Near_Jump)
  FFF556DB  6016              sub     #1, r6
loc_FFF556DD:
  ; XREF IN: 0xFFF556DA(Code_Near_Jump)
  FFF556DD  5B61              movu.b  r6, r1
  FFF556DF  39D105            bsr.w   sub_FFF55CB0  ; XREF OUT: 0xFFF55CB0:sub_FFF55CB0
  FFF556E2  6101              cmp     #0, r1
  FFF556E4  21F7              bne.b   loc_FFF556DB  ; XREF OUT: 0xFFF556DB:loc_FFF556DB
  FFF556E6  807E              mov.b   r6, 1[r7]
  FFF556E8  39ABF9            bsr.w   sub_FFF55093  ; XREF OUT: 0xFFF55093:sub_FFF55093
  FFF556EB  05A45BFE          bsr.a   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
  FFF556EF  3F6702            rtsd    #8, r6-r7
loc_FFF556F2:
  ; XREF IN: 0xFFF556D0(Code_Near_Jump)
  FFF556F2  6126              cmp     #2, r6
  FFF556F4  211C              bne.b   loc_FFF55710  ; XREF OUT: 0xFFF55710:loc_FFF55710
  FFF556F6  B079              movu.b  1[r7], r1
  FFF556F8  05786400          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF556FC  B0F2              movu.b  2[r7], r2
  FFF556FE  8171              mov.b   r1, 4[r7]
  FFF55700  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55706  39C105            bsr.w   sub_FFF55CC7  ; XREF OUT: 0xFFF55CC7:sub_FFF55CC7
  FFF55709  3960F9            bsr.w   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
  FFF5570C  05CF5BFE          bsr.a   loc_FFF3B2DB  ; XREF OUT: 0xFFF3B2DB:loc_FFF3B2DB
loc_FFF55710:
  ; XREF IN: 0xFFF556F4(Code_Near_Jump)
  FFF55710  3F6702            rtsd    #8, r6-r7
