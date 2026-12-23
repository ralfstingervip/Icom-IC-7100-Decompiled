; ============================================================================
; Function: sub_FFF792EB
; Address:  0xFFF792EB - 0xFFF79322 (size=55 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF5FCFA (sub_FFF5FC53) [Code_Near_Call]
;   <- 0xFFF5FE76 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEA1 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FF49 (sub_FFF5FF45) [Code_Near_Jump]
;   <- 0xFFF60DE8 (sub_FFF60DE4) [Code_Near_Jump]
;   <- 0xFFF7A090 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A0E2 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A725 (sub_FFF7A6E3) [Code_Near_Call]
;   <- 0xFFF7A744 (sub_FFF7A73C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF77D9A (sub_FFF77D9A) [Code_Near_Call]
;   -> 0xFFF77D12 (sub_FFF77D12) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF792EB:
  ; XREF IN: 0xFFF5FCFA(Code_Near_Call), 0xFFF5FE76(Code_Near_Call), 0xFFF5FEA1(Code_Near_Call), 0xFFF5FF49(Code_Near_Jump), 0xFFF60DE8(Code_Near_Jump), 0xFFF7A090(Code_Near_Call), 0xFFF7A0E2(Code_Near_Call), 0xFFF7A725(Code_Near_Call), ... (+1)
  FFF792EB  6E68              pushm   r6-r8
  FFF792ED  6040              sub     #4, sp
  FFF792EF  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF792F5  EC48              mov.l   [r4], r8
  FFF792F7  EF16              mov.l   r1, r6
  FFF792F9  EC81              mov.l   [r8], r1
  FFF792FB  EF27              mov.l   r2, r7
  FFF792FD  05381200          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF79301  EF03              mov.l   sp, r3
  FFF79303  6602              mov.l   #0, r2
  FFF79305  EF61              mov.l   r6, r1
  FFF79307  3993EA            bsr.w   sub_FFF77D9A  ; XREF OUT: 0xFFF77D9A:sub_FFF77D9A
  FFF7930A  711600            add     #0, r1, r6
  FFF7930D  1A                bne.s   loc_FFF79317  ; XREF OUT: 0xFFF79317:loc_FFF79317
  FFF7930E  EC01              mov.l   4+var_4[sp], r1
  FFF79310  EF72              mov.l   r7, r2
  FFF79312  3900EA            bsr.w   sub_FFF77D12  ; XREF OUT: 0xFFF77D12:sub_FFF77D12
  FFF79315  EF16              mov.l   r1, r6
loc_FFF79317:
  ; XREF IN: 0xFFF7930D(Code_Near_Jump)
  FFF79317  EC81              mov.l   [r8], r1
  FFF79319  05321200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF7931D  EF61              mov.l   r6, r1
  FFF7931F  3F6804            rtsd    #10h, r6-r8
