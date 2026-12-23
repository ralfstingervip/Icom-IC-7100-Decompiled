; ============================================================================
; Function: sub_FFF05BD0
; Address:  0xFFF05BD0 - 0xFFF05C0F (size=63 bytes, chunks=1)
; Callers (59):
;   <- 0xFFF0373B (sub_FFF03691) [Code_Near_Call]
;   <- 0xFFF03744 (sub_FFF03742) [Code_Near_Call]
;   <- 0xFFF0398A (sub_FFF047FC) [Code_Near_Jump]
;   <- 0xFFF03994 (sub_FFF047FC) [Code_Near_Jump]
;   <- 0xFFF058FF (sub_FFF058BA) [Code_Near_Call]
;   <- 0xFFF05A1E (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0A073 (sub_FFF0A067) [Code_Near_Call]
;   <- 0xFFF0C32F (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C36B (sub_FFF0C33E) [Code_Near_Call]
;   <- 0xFFF0C481 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0CA59 (sub_FFF0CA3F) [Code_Near_Call]
;   <- 0xFFF0CAA9 (sub_FFF0CA6C) [Code_Near_Call]
;   <- 0xFFF0D396 (sub_FFF0D353) [Code_Near_Call]
;   <- 0xFFF0DF2D (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DF60 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E41E (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0FBC2 (sub_FFF0FB52) [Code_Near_Call]
;   <- 0xFFF107B1 (sub_FFF1078A) [Code_Near_Call]
;   <- 0xFFF10906 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10CD0 (sub_FFF10C32) [Code_Near_Call]
;   <- 0xFFF1DDD6 (sub_FFF1DD75) [Code_Near_Call]
;   <- 0xFFF1EBAD (sub_FFF1E125) [Code_Near_Jump]
;   <- 0xFFF1EC03 (sub_FFF1EBB1) [Code_Near_Call]
;   <- 0xFFF1F515 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F5A3 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF2268A (sub_FFF22685) [Code_Near_Call]
;   <- 0xFFF226BC (sub_FFF226B7) [Code_Near_Call]
;   <- 0xFFF22A07 (sub_FFF229E6) [Code_Near_Call]
;   <- 0xFFF24439 (sub_FFF243AA) [Code_Near_Call]
;   <- 0xFFF28C6B (sub_FFF28BE6) [Code_Near_Call]
;   <- 0xFFF28CA5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF34997 (sub_FFF34991) [Code_Near_Call]
;   <- 0xFFF349C4 (sub_FFF349BE) [Code_Near_Call]
;   <- 0xFFF34A92 (sub_FFF34A69) [Code_Near_Jump]
;   <- 0xFFF36C31 (sub_FFF36BFD) [Code_Near_Jump]
;   <- 0xFFF39F06 (sub_FFF39EE5) [Code_Near_Call]
;   <- 0xFFF3A597 (sub_FFF3A52A) [Code_Near_Jump]
;   <- 0xFFF42039 (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF42122 (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF42133 (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF422DD (sub_FFF422C0) [Code_Near_Call]
;   <- 0xFFF4248A (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF439E5 (sub_FFF4394F) [Code_Near_Call]
;   <- 0xFFF43F01 (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF4CF1A (sub_FFF4CEA3) [Code_Near_Call]
;   <- 0xFFF4E383 (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF50B93 (sub_FFF50B24) [Code_Near_Jump]
;   <- 0xFFF50CA2 (sub_FFF50C65) [Code_Near_Jump]
;   <- 0xFFF5370C (sub_FFF536AF) [Code_Near_Jump]
;   <- 0xFFF537EA (sub_FFF537AD) [Code_Near_Jump]
;   ... (9 more callers)
; Callees (2):
;   -> 0xFFF05C0F (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF05C3A (sub_FFF05C0F) [Code_Near_Jump]
; ============================================================================

sub_FFF05BD0:
  ; XREF IN: 0xFFF0373B(Code_Near_Call), 0xFFF03744(Code_Near_Call), 0xFFF0398A(Code_Near_Jump), 0xFFF03994(Code_Near_Jump), 0xFFF058FF(Code_Near_Call), 0xFFF05A1E(Code_Near_Call), 0xFFF0A073(Code_Near_Call), 0xFFF0C32F(Code_Near_Call), ... (+51)
  FFF05BD0  5B11              movu.b  r1, r1
  FFF05BD2  6101              cmp     #0, r1
  FFF05BD4  203A              beq.b   loc_FFF05C0E  ; XREF OUT: 0xFFF05C0E:loc_FFF05C0E
  FFF05BD6  61F1              cmp     #0Fh, r1
  FFF05BD8  280B              bge.b   loc_FFF05BE3  ; XREF OUT: 0xFFF05BE3:loc_FFF05BE3
  FFF05BDA  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF05BE0  B154              movu.b  4[r5], r4
  FFF05BE2  0D                bra.s   loc_FFF05BE7  ; XREF OUT: 0xFFF05BE7:loc_FFF05BE7
loc_FFF05BE3:
  ; XREF IN: 0xFFF05BD8(Code_Near_Jump)
  FFF05BE3  60E1              sub     #0Eh, r1
  FFF05BE5  6614              mov.l   #1, r4
loc_FFF05BE7:
  ; XREF IN: 0xFFF05BE2(Code_Near_Jump)
  FFF05BE7  FB523CD3F7FF      mov.l   #unk_FFF7D33C, r5  ; XREF OUT: 0xFFF7D33C:unk_FFF7D33C
  FFF05BED  5B11              movu.b  r1, r1
  FFF05BEF  FE6153            mov.l   [r1, r5], r3
  FFF05BF2  FB229C020000      mov.l   #byte_29C, r2  ; XREF OUT: 0x0000029C:byte_29C
  FFF05BF8  81A4              mov.b   r4, 6[r2]
  FFF05BFA  E323              mov.l   r3, [r2]
  FFF05BFC  81A9              mov.b   r1, 7[r2]
  FFF05BFE  6104              cmp     #0, r4
  FFF05C00  1C                bne.s   loc_FFF05C04  ; XREF OUT: 0xFFF05C04:loc_FFF05C04
  FFF05C01  390E00            bsr.w   sub_FFF05C0F  ; XREF OUT: 0xFFF05C0F:sub_FFF05C0F
loc_FFF05C04:
  ; XREF IN: 0xFFF05C00(Code_Near_Jump)
  FFF05C04  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05C0A  F057              bset    #7, [r5].b
  FFF05C0C  2E2E              bra.b   loc_FFF05C3A  ; XREF OUT: 0xFFF05C3A:loc_FFF05C3A
loc_FFF05C0E:
  ; XREF IN: 0xFFF05BD4(Code_Near_Jump)
  FFF05C0E  02                rts
