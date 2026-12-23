; ============================================================================
; Function: sub_FFF35D14
; Address:  0xFFF35D14 - 0xFFF35D33 (size=31 bytes, chunks=1)
; Callers (47):
;   <- 0xFFF2C722 (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF47DA7 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF488FA (sub_FFF4881A) [Code_Near_Jump]
;   <- 0xFFF489CA (sub_FFF489B9) [Code_Near_Call]
;   <- 0xFFF4929D (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF49B17 (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF4A687 (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF545F6 (sub_FFF545C5) [Code_Near_Call]
;   <- 0xFFF5467E (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54741 (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF5477A (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF54836 (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF54C8C (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF54D12 (sub_FFF54CE6) [Code_Near_Call]
;   <- 0xFFF54D27 (sub_FFF54D1B) [Code_Near_Jump]
;   <- 0xFFF56554 (sub_FFF56523) [Code_Near_Jump]
;   <- 0xFFF56572 (sub_FFF56558) [Code_Near_Jump]
;   <- 0xFFF57C4F (sub_FFF57C2E) [Code_Near_Call]
;   <- 0xFFF57C78 (sub_FFF57C58) [Code_Near_Jump]
;   <- 0xFFF57E8D (sub_FFF57D52) [Code_Near_Call]
;   <- 0xFFF5A5E5 (sub_FFF5A5C4) [Code_Near_Call]
;   <- 0xFFF5B142 (sub_FFF5B00E) [Code_Near_Call]
;   <- 0xFFF5C17C (sub_FFF5C13E) [Code_Near_Jump]
;   <- 0xFFF5C473 (sub_FFF5C3BF) [Code_Near_Call]
;   <- 0xFFF5C66E (sub_FFF5C64A) [Code_Near_Jump]
;   <- 0xFFF5C7FF (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CB11 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CF2A (sub_FFF5CF0D) [Code_Near_Call]
;   <- 0xFFF5CF55 (sub_FFF5CF0D) [Code_Near_Call]
;   <- 0xFFF5CF7D (sub_FFF5CF5E) [Code_Near_Call]
;   <- 0xFFF5CFBC (sub_FFF5CF5E) [Code_Near_Call]
;   <- 0xFFF5E8A1 (sub_FFF5E825) [Code_Near_Call]
;   <- 0xFFF62836 (sub_FFF62817) [Code_Near_Call]
;   <- 0xFFF62862 (sub_FFF62817) [Code_Near_Call]
;   <- 0xFFF6D7C5 (sub_FFF6D77F) [Code_Near_Jump]
;   <- 0xFFF6D7E1 (sub_FFF6D7C9) [Code_Near_Call]
;   <- 0xFFF6D83E (sub_FFF6D7FD) [Code_Near_Call]
;   <- 0xFFF6D86A (sub_FFF6D847) [Code_Near_Call]
;   <- 0xFFF6EB34 (sub_FFF6EAEE) [Code_Near_Jump]
;   <- 0xFFF6EB50 (sub_FFF6EB38) [Code_Near_Call]
;   <- 0xFFF6EBAD (sub_FFF6EB6C) [Code_Near_Call]
;   <- 0xFFF6EBD9 (sub_FFF6EBB6) [Code_Near_Call]
;   <- 0xFFF6FD84 (sub_FFF6FD3E) [Code_Near_Jump]
;   <- 0xFFF6FDA0 (sub_FFF6FD88) [Code_Near_Call]
;   <- 0xFFF6FDD4 (sub_FFF6FDBC) [Code_Near_Call]
;   <- 0xFFF6FDF5 (sub_FFF6FDDD) [Code_Near_Call]
;   <- 0xFFF79C8A (sub_FFF79C3D) [Code_Near_Call]
; ============================================================================

sub_FFF35D14:
  ; XREF IN: 0xFFF2C722(Code_Near_Call), 0xFFF47DA7(Code_Near_Call), 0xFFF488FA(Code_Near_Jump), 0xFFF489CA(Code_Near_Call), 0xFFF4929D(Code_Near_Call), 0xFFF49B17(Code_Near_Call), 0xFFF4A687(Code_Near_Call), 0xFFF545F6(Code_Near_Call), ... (+39)
  FFF35D14  7FB8              clrpsw  i
loc_FFF35D16:
  ; XREF IN: 0xFFF35D1B(Code_Near_Jump)
  FFF35D16  FD6A05            mvfc    psw, r5
  FFF35D19  7D05              btst    #10h, r5
  FFF35D1B  21FB              bne.b   loc_FFF35D16  ; XREF OUT: 0xFFF35D16:loc_FFF35D16
  FFF35D1D  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF35D22  F2511202          bset    #1, 212h[r5].b
  FFF35D26  FB5E908108        mov.l   #byte_88190, r5  ; XREF OUT: 0x00088190:byte_88190
  FFF35D2B  F15004            bset    #0, 4[r5].b
  FFF35D2E  7FA8              setpsw  i
  FFF35D30  6601              mov.l   #0, r1
  FFF35D32  02                rts
