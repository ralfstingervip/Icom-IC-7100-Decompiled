; ============================================================================
; Function: sub_FFF1C6B9
; Address:  0xFFF1C6B9 - 0xFFF1C721 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B983 (sub_FFF1B771) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF4499C (sub_FFF4499C) [Code_Near_Call]
;   -> 0xFFF449B5 (sub_FFF449B5) [Code_Near_Call]
;   -> 0xFFF449D0 (sub_FFF449D0) [Code_Near_Jump]
; ============================================================================

sub_FFF1C6B9:
  ; XREF IN: 0xFFF1B983(Code_Near_Call)
  FFF1C6B9  7EA6              push.l  r6
  FFF1C6BB  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF1C6C1  5845              movu.b  [r4], r5
  FFF1C6C3  FB32E0E90000      mov.l   #byte_E9E0, r3  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C6C9  6606              mov.l   #0, r6
  FFF1C6CB  F039              bclr    #1, [r3].b
  FFF1C6CD  6105              cmp     #0, r5
  FFF1C6CF  204A              beq.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C6D1  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C6D7  5845              movu.b  [r4], r5
  FFF1C6D9  6105              cmp     #0, r5
  FFF1C6DB  213E              bne.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C6DD  05A0FAFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C6E1  6101              cmp     #0, r1
  FFF1C6E3  2136              bne.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C6E5  05B78202          bsr.a   sub_FFF4499C  ; XREF OUT: 0xFFF4499C:sub_FFF4499C
  FFF1C6E9  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C6EF  5845              movu.b  [r4], r5
  FFF1C6F1  EF16              mov.l   r1, r6
  FFF1C6F3  6115              cmp     #1, r5
  FFF1C6F5  2124              bne.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C6F7  FB52B8B50000      mov.l   #byte_B5B8, r5  ; XREF OUT: 0x0000B5B8:byte_B5B8
  FFF1C6FD  F453              btst    #3, [r5].b
  FFF1C6FF  201A              beq.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C701  F455              btst    #5, [r5].b
  FFF1C703  2016              beq.b   loc_FFF1C719  ; XREF OUT: 0xFFF1C719:loc_FFF1C719
  FFF1C705  6416              and     #1, r6
  FFF1C707  FD74D601          xor     #1, r6
  FFF1C70B  EF61              mov.l   r6, r1
  FFF1C70D  05A88202          bsr.a   sub_FFF449B5  ; XREF OUT: 0xFFF449B5:sub_FFF449B5
  FFF1C711  FB32E0E90000      mov.l   #byte_E9E0, r3  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C717  F031              bset    #1, [r3].b
loc_FFF1C719:
  ; XREF IN: 0xFFF1C6CF(Code_Near_Jump), 0xFFF1C6DB(Code_Near_Jump), 0xFFF1C6E3(Code_Near_Jump), 0xFFF1C6F5(Code_Near_Jump), 0xFFF1C6FF(Code_Near_Jump), 0xFFF1C703(Code_Near_Jump)
  FFF1C719  5B61              movu.b  r6, r1
  FFF1C71B  7EB6              pop     r6
  FFF1C71D  04B38202          bra.a   sub_FFF449D0  ; XREF OUT: 0xFFF449D0:sub_FFF449D0
