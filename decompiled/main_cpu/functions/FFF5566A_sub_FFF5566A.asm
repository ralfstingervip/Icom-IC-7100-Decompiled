; ============================================================================
; Function: sub_FFF5566A
; Address:  0xFFF5566A - 0xFFF556B8 (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38758 (sub_FFF38754) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5B624 (sub_FFF5B624) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF55CC7 (sub_FFF55CC7) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   -> 0xFFF3B2DB (sub_FFF3B2CC) [Code_Near_Jump]
; ============================================================================

sub_FFF5566A:
  ; XREF IN: 0xFFF38758(Code_Near_Call)
  FFF5566A  7EA6              push.l  r6
  FFF5566C  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55672  B0E4              movu.b  2[r6], r4
  FFF55674  FB327CF20000      mov.l   #byte_F27C, r3  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF5567A  6434              and     #3, r4
  FFF5567C  FEC432            movu.b  [r4, r3], r2
  FFF5567F  B069              movu.b  1[r6], r1
  FFF55681  05A35F00          bsr.a   sub_FFF5B624  ; XREF OUT: 0xFFF5B624:sub_FFF5B624
  FFF55685  75417B            mov.l   #7Bh, r1 ; '{'
  FFF55688  05786CFE          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF5568C  B069              movu.b  1[r6], r1
  FFF5568E  05E26400          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55692  B0E2              movu.b  2[r6], r2
  FFF55694  8161              mov.b   r1, 4[r6]
  FFF55696  4712              cmp     r1, r2
  FFF55698  290C              blt.b   loc_FFF556A4  ; XREF OUT: 0xFFF556A4:loc_FFF556A4
  FFF5569A  7112FF            add     #-1, r1, r2
  FFF5569D  6101              cmp     #0, r1
  FFF5569F  1B                bne.s   loc_FFF556A2  ; XREF OUT: 0xFFF556A2:loc_FFF556A2
  FFF556A0  6602              mov.l   #0, r2
loc_FFF556A2:
  ; XREF IN: 0xFFF5569F(Code_Near_Jump)
  FFF556A2  80E2              mov.b   r2, 2[r6]
loc_FFF556A4:
  ; XREF IN: 0xFFF55698(Code_Near_Jump)
  FFF556A4  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF556AA  5B22              movu.b  r2, r2
  FFF556AC  391B06            bsr.w   sub_FFF55CC7  ; XREF OUT: 0xFFF55CC7:sub_FFF55CC7
  FFF556AF  39BAF9            bsr.w   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
  FFF556B2  7EB6              pop     r6
  FFF556B4  04275CFE          bra.a   loc_FFF3B2DB  ; XREF OUT: 0xFFF3B2DB:loc_FFF3B2DB
