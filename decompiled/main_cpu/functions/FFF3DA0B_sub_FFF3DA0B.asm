; ============================================================================
; Function: sub_FFF3DA0B
; Address:  0xFFF3DA0B - 0xFFF3DA39 (size=91 bytes, chunks=2)
; Callers (10):
;   <- 0xFFF083A0 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083F2 (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF1CE00 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF2903D (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF3D96E (sub_FFF3D96E) [Code_Near_Call]
;   <- 0xFFF3D9DB (sub_FFF3D9D0) [Code_Near_Jump]
;   <- 0xFFF3DA05 (sub_FFF3D9DE) [Code_Near_Call]
;   <- 0xFFF3DA39 (sub_FFF3DA39) [Code_Near_Jump]
;   <- 0xFFF43640 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF6602C (sub_FFF65FF8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13422 (sub_FFF13422) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3DA0B..0xFFF3DA39 ---
sub_FFF3DA0B:
  ; XREF IN: 0xFFF083A0(Code_Near_Call), 0xFFF083F2(Code_Near_Call), 0xFFF1CE00(Code_Near_Call), 0xFFF2903D(Code_Near_Call), 0xFFF3D96E(Code_Near_Call), 0xFFF3D9DB(Code_Near_Jump), 0xFFF3DA05(Code_Near_Call), 0xFFF3DA39(Code_Near_Jump), ... (+2)
  FFF3DA0B  6605              mov.l   #0, r5
  FFF3DA0D  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DA13  D345              mov.w   r5, [r4]
  FFF3DA15  C74531            mov.b   r5, 31h[r4]
  FFF3DA18  96C5              mov.w   r5, 34h[r4]
  FFF3DA1A  C7452A            mov.b   r5, 2Ah[r4]
  FFF3DA1D  80C5              mov.b   r5, 2[r4]
  FFF3DA1F  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3DA25  C345              mov.b   r5, [r4]
  FFF3DA27  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3DA2D  80CD              mov.b   r5, 3[r4]
  FFF3DA2F  8145              mov.b   r5, 4[r4]
  FFF3DA31  834D              mov.b   r5, 0Dh[r4]
  FFF3DA33  83C5              mov.b   r5, 0Eh[r4]
  FFF3DA35  04BC5EFD          bra.a   loc_FFF138F1  ; XREF OUT: 0xFFF138F1:loc_FFF138F1
; --- Chunk 0xFFF138F1..0xFFF1391E ---
loc_FFF138F1:
  ; XREF IN: 0xFFF3DA35(Code_Near_Jump)
  FFF138F1  6615              mov.l   #1, r5
  FFF138F3  FB42DE360000      mov.l   #byte_36DE, r4  ; XREF OUT: 0x000036DE:byte_36DE
  FFF138F9  82C5              mov.b   r5, 0Ah[r4]
  FFF138FB  C345              mov.b   r5, [r4]
  FFF138FD  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF13903  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF13909  3C5D00            mov.b   #0, 0Dh[r5]
  FFF1390C  AB45              mov.l   30h[r4], r5
  FFF1390E  FB4274040000      mov.l   #byte_474, r4  ; XREF OUT: 0x00000474:byte_474
  FFF13914  7725FF00C0        and     #-3FFF01h, r5
  FFF13919  A345              mov.l   r5, 30h[r4]
  FFF1391B  3807FB            bra.w   sub_FFF13422  ; XREF OUT: 0xFFF13422:sub_FFF13422
