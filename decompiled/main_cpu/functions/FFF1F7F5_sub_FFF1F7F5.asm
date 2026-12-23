; ============================================================================
; Function: sub_FFF1F7F5
; Address:  0xFFF1F7F5 - 0xFFF1F7F9 (size=76 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1F7FB (sub_FFF1F7F9) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2B0FD (sub_FFF2B0FD) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1F7F5..0xFFF1F7F9 ---
sub_FFF1F7F5:
  ; XREF IN: 0xFFF7F6EC(Data_Offset)
  FFF1F7F5  6611              mov.l   #1, r1
  FFF1F7F7  2EB6              bra.b   loc_FFF1F7AD  ; XREF OUT: 0xFFF1F7AD:loc_FFF1F7AD
; --- Chunk 0xFFF1F7AD..0xFFF1F7F5 ---
loc_FFF1F7AD:
  ; XREF IN: 0xFFF1F7F7(Code_Near_Jump), 0xFFF1F7FB(Code_Near_Jump)
  FFF1F7AD  7EA6              push.l  r6
  FFF1F7AF  FB6254080000      mov.l   #byte_854, r6  ; XREF OUT: 0x00000854:byte_854
  FFF1F7B5  B5E5              movu.b  16h[r6], r5
  FFF1F7B7  755564            cmp     #64h, r5 ; 'd'
  FFF1F7BA  2836              bge.b   loc_FFF1F7F0  ; XREF OUT: 0xFFF1F7F0:loc_FFF1F7F0
  FFF1F7BC  5B14              movu.b  r1, r4
  FFF1F7BE  B5E9              movu.b  17h[r6], r1
  FFF1F7C0  6643              mov.l   #4, r3
  FFF1F7C2  6602              mov.l   #0, r2
  FFF1F7C4  059AB4FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F7C8  B5E2              movu.b  16h[r6], r2
  FFF1F7CA  85E9              mov.b   r1, 17h[r6]
  FFF1F7CC  056AB700          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF1F7D0  6101              cmp     #0, r1
  FFF1F7D2  2110              bne.b   loc_FFF1F7E2  ; XREF OUT: 0xFFF1F7E2:loc_FFF1F7E2
  FFF1F7D4  B5E2              movu.b  16h[r6], r2
  FFF1F7D6  B5E9              movu.b  17h[r6], r1
  FFF1F7D8  0525B900          bsr.a   sub_FFF2B0FD  ; XREF OUT: 0xFFF2B0FD:sub_FFF2B0FD
  FFF1F7DC  6611              mov.l   #1, r1
  FFF1F7DE  057B8F00          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF1F7E2:
  ; XREF IN: 0xFFF1F7D2(Code_Near_Jump)
  FFF1F7E2  6611              mov.l   #1, r1
  FFF1F7E4  05844DFF          bsr.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
  FFF1F7E8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F7EE  F054              bset    #4, [r5].b
loc_FFF1F7F0:
  ; XREF IN: 0xFFF1F7BA(Code_Near_Jump)
  FFF1F7F0  6601              mov.l   #0, r1
  FFF1F7F2  3F6601            rtsd    #4, r6-r6
