; ============================================================================
; Function: sub_FFF27863
; Address:  0xFFF27863 - 0xFFF278DB (size=120 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2149F (sub_FFF2149F) [Code_Near_Call]
;   -> 0xFFF214F3 (sub_FFF214F3) [Code_Near_Call]
; ============================================================================

sub_FFF27863:
  ; XREF IN: 0xFFF84A8C(Data_Offset)
  FFF27863  6E67              pushm   r6-r7
  FFF27865  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2786B  B251              movu.b  8[r5], r1
  FFF2786D  64F1              and     #0Fh, r1
  FFF2786F  050A6CFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF27873  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF27879  EF16              mov.l   r1, r6
  FFF2787B  F457              btst    #7, [r5].b
  FFF2787D  210C              bne.b   loc_FFF27889  ; XREF OUT: 0xFFF27889:loc_FFF27889
  FFF2787F  EF61              mov.l   r6, r1
  FFF27881  051E9CFF          bsr.a   sub_FFF2149F  ; XREF OUT: 0xFFF2149F:sub_FFF2149F
  FFF27885  6101              cmp     #0, r1
  FFF27887  2122              bne.b   loc_FFF278A9  ; XREF OUT: 0xFFF278A9:loc_FFF278A9
loc_FFF27889:
  ; XREF IN: 0xFFF2787D(Code_Near_Jump)
  FFF27889  FB72A2B20000      mov.l   #byte_B2A2, r7  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF2788F  F87400            mov.b   #0, [r7]
  FFF27892  6611              mov.l   #1, r1
  FFF27894  055F9CFF          bsr.a   sub_FFF214F3  ; XREF OUT: 0xFFF214F3:sub_FFF214F3
  FFF27898  6C61              shll    #6, r1
  FFF2789A  72118000          add     #80h, r1, r1
  FFF2789E  FD7881FF00        div     #0FFh, r1
  FFF278A3  8079              mov.b   r1, 1[r7]
  FFF278A5  6604              mov.l   #0, r4
  FFF278A7  2E2F              bra.b   loc_FFF278D6  ; XREF OUT: 0xFFF278D6:loc_FFF278D6
loc_FFF278A9:
  ; XREF IN: 0xFFF27887(Code_Near_Jump)
  FFF278A9  6611              mov.l   #1, r1
  FFF278AB  FB72A2B20000      mov.l   #byte_B2A2, r7  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF278B1  C371              mov.b   r1, [r7]
  FFF278B3  05409CFF          bsr.a   sub_FFF214F3  ; XREF OUT: 0xFFF214F3:sub_FFF214F3
  FFF278B7  6C61              shll    #6, r1
  FFF278B9  72118000          add     #80h, r1, r1
  FFF278BD  FB429AC10000      mov.l   #byte_C19A, r4  ; XREF OUT: 0x0000C19A:byte_C19A
  FFF278C3  FD7881FF00        div     #0FFh, r1
  FFF278C8  FEC645            movu.b  [r6, r4], r5
  FFF278CB  FB3276BAF9FF      mov.l   #unk_FFF9BA76, r3  ; XREF OUT: 0xFFF9BA76:unk_FFF9BA76
  FFF278D1  FEC534            movu.b  [r5, r3], r4
  FFF278D4  8079              mov.b   r1, 1[r7]
loc_FFF278D6:
  ; XREF IN: 0xFFF278A7(Code_Near_Jump)
  FFF278D6  80F4              mov.b   r4, 2[r7]
  FFF278D8  3F6702            rtsd    #8, r6-r7
