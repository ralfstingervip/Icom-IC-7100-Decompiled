; ============================================================================
; Function: sub_FFF3DBD5
; Address:  0xFFF3DBD5 - 0xFFF3DBF2 (size=29 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF369E5 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36BDA (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A51D (sub_FFF3A24B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
; ============================================================================

sub_FFF3DBD5:
  ; XREF IN: 0xFFF369E5(Code_Near_Call), 0xFFF36BDA(Code_Near_Call), 0xFFF3A51D(Code_Near_Call)
  FFF3DBD5  7EA6              push.l  r6
  FFF3DBD7  3988FE            bsr.w   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF3DBDA  6606              mov.l   #0, r6
  FFF3DBDC  6101              cmp     #0, r1
  FFF3DBDE  200F              beq.b   loc_FFF3DBED  ; XREF OUT: 0xFFF3DBED:loc_FFF3DBED
  FFF3DBE0  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3DBE6  B34D              movu.b  0Dh[r4], r5
  FFF3DBE8  6105              cmp     #0, r5
  FFF3DBEA  1B                bne.s   loc_FFF3DBED  ; XREF OUT: 0xFFF3DBED:loc_FFF3DBED
  FFF3DBEB  6616              mov.l   #1, r6
loc_FFF3DBED:
  ; XREF IN: 0xFFF3DBDE(Code_Near_Jump), 0xFFF3DBEA(Code_Near_Jump)
  FFF3DBED  EF61              mov.l   r6, r1
  FFF3DBEF  3F6601            rtsd    #4, r6-r6
