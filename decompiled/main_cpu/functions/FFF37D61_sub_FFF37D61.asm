; ============================================================================
; Function: sub_FFF37D61
; Address:  0xFFF37D61 - 0xFFF37D70 (size=48 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF142FA (sub_FFF14278) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF37D61..0xFFF37D70 ---
sub_FFF37D61:
  ; XREF IN: 0xFFF80028(Data_Offset)
  FFF37D61  FB425AB6F9FF      mov.l   #unk_FFF9B65A, r4  ; XREF OUT: 0xFFF9B65A:unk_FFF9B65A
  FFF37D67  5B15              movu.b  r1, r5
  FFF37D69  FEC541            movu.b  [r5, r4], r1
  FFF37D6C  04F0C4FD          bra.a   loc_FFF1425C  ; XREF OUT: 0xFFF1425C:loc_FFF1425C
; --- Chunk 0xFFF1425C..0xFFF14278 ---
loc_FFF1425C:
  ; XREF IN: 0xFFF37D6C(Code_Near_Jump)
  FFF1425C  7EA6              push.l  r6
  FFF1425E  5B15              movu.b  r1, r5
  FFF14260  7155AA            add     #-56h, r5, r5
  FFF14263  6616              mov.l   #1, r6
  FFF14265  755510            cmp     #10h, r5
  FFF14268  2505              bleu.b  loc_FFF1426D  ; XREF OUT: 0xFFF1426D:loc_FFF1426D
  FFF1426A  389300            bra.w   loc_FFF142FD  ; XREF OUT: 0xFFF142FD:loc_FFF142FD
loc_FFF1426D:
  ; XREF IN: 0xFFF14268(Code_Near_Jump)
  FFF1426D  FBE2E2FAF9FF      mov.l   #unk_FFF9FAE2, r14  ; XREF OUT: 0xFFF9FAE2:unk_FFF9FAE2
  FFF14273  FE55EE            mov.w   [r5, r14], r14
  FFF14276  7F4E              bra.l   r14
; --- Chunk 0xFFF142FD..0xFFF14302 ---
loc_FFF142FD:
  ; XREF IN: 0xFFF1426A(Code_Near_Jump), 0xFFF142FA(Code_Near_Jump)
  FFF142FD  EF61              mov.l   r6, r1
  FFF142FF  3F6601            rtsd    #4, r6-r6
