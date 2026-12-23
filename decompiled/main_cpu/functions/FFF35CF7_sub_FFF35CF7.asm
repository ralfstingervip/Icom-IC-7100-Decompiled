; ============================================================================
; Function: sub_FFF35CF7
; Address:  0xFFF35CF7 - 0xFFF35D14 (size=29 bytes, chunks=1)
; Callers (52):
;   <- 0xFFF2C712 (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF47C7F (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47D01 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47D85 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF4881C (sub_FFF4881A) [Code_Near_Call]
;   <- 0xFFF489BB (sub_FFF489B9) [Code_Near_Call]
;   <- 0xFFF49210 (sub_FFF46DA1) [Code_Near_Call]
;   <- 0xFFF49AFC (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF4A678 (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF545D1 (sub_FFF545C5) [Code_Near_Call]
;   <- 0xFFF54652 (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54725 (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54766 (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF5481A (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF54C6D (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF54CF0 (sub_FFF54CE6) [Code_Near_Call]
;   <- 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   <- 0xFFF5652B (sub_FFF56523) [Code_Near_Call]
;   <- 0xFFF56560 (sub_FFF56558) [Code_Near_Call]
;   <- 0xFFF57C34 (sub_FFF57C2E) [Code_Near_Call]
;   <- 0xFFF57C5C (sub_FFF57C58) [Code_Near_Call]
;   <- 0xFFF57E23 (sub_FFF57D52) [Code_Near_Call]
;   <- 0xFFF5A5C6 (sub_FFF5A5C4) [Code_Near_Call]
;   <- 0xFFF5B12E (sub_FFF5B00E) [Code_Near_Call]
;   <- 0xFFF5C142 (sub_FFF5C13E) [Code_Near_Call]
;   <- 0xFFF5C41E (sub_FFF5C3BF) [Code_Near_Call]
;   <- 0xFFF5C650 (sub_FFF5C64A) [Code_Near_Call]
;   <- 0xFFF5C7DD (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CAF3 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CF11 (sub_FFF5CF0D) [Code_Near_Call]
;   <- 0xFFF5CF45 (sub_FFF5CF0D) [Code_Near_Call]
;   <- 0xFFF5CF64 (sub_FFF5CF5E) [Code_Near_Call]
;   <- 0xFFF5CFAC (sub_FFF5CF5E) [Code_Near_Call]
;   <- 0xFFF5E870 (sub_FFF5E825) [Code_Near_Call]
;   <- 0xFFF6281D (sub_FFF62817) [Code_Near_Call]
;   <- 0xFFF62852 (sub_FFF62817) [Code_Near_Call]
;   <- 0xFFF6D787 (sub_FFF6D77F) [Code_Near_Call]
;   <- 0xFFF6D7AE (sub_FFF6D77F) [Code_Near_Call]
;   <- 0xFFF6D7CD (sub_FFF6D7C9) [Code_Near_Call]
;   <- 0xFFF6D807 (sub_FFF6D7FD) [Code_Near_Call]
;   <- 0xFFF6D84B (sub_FFF6D847) [Code_Near_Call]
;   <- 0xFFF6EAF6 (sub_FFF6EAEE) [Code_Near_Call]
;   <- 0xFFF6EB1D (sub_FFF6EAEE) [Code_Near_Call]
;   <- 0xFFF6EB3C (sub_FFF6EB38) [Code_Near_Call]
;   <- 0xFFF6EB76 (sub_FFF6EB6C) [Code_Near_Call]
;   <- 0xFFF6EBBA (sub_FFF6EBB6) [Code_Near_Call]
;   <- 0xFFF6FD46 (sub_FFF6FD3E) [Code_Near_Call]
;   <- 0xFFF6FD6D (sub_FFF6FD3E) [Code_Near_Call]
;   <- 0xFFF6FD8C (sub_FFF6FD88) [Code_Near_Call]
;   <- 0xFFF6FDBE (sub_FFF6FDBC) [Code_Near_Call]
;   ... (2 more callers)
; ============================================================================

sub_FFF35CF7:
  ; XREF IN: 0xFFF2C712(Code_Near_Call), 0xFFF47C7F(Code_Near_Call), 0xFFF47D01(Code_Near_Call), 0xFFF47D85(Code_Near_Call), 0xFFF4881C(Code_Near_Call), 0xFFF489BB(Code_Near_Call), 0xFFF49210(Code_Near_Call), 0xFFF49AFC(Code_Near_Call), ... (+44)
  FFF35CF7  7FB8              clrpsw  i
loc_FFF35CF9:
  ; XREF IN: 0xFFF35CFE(Code_Near_Jump)
  FFF35CF9  FD6A05            mvfc    psw, r5
  FFF35CFC  7D05              btst    #10h, r5
  FFF35CFE  21FB              bne.b   loc_FFF35CF9  ; XREF OUT: 0xFFF35CF9:loc_FFF35CF9
  FFF35D00  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF35D05  F2491202          bclr    #1, 212h[r4].b
loc_FFF35D09:
  ; XREF IN: 0xFFF35D0D(Code_Near_Jump)
  FFF35D09  F6411202          btst    #1, 212h[r4].b
  FFF35D0D  21FC              bne.b   loc_FFF35D09  ; XREF OUT: 0xFFF35D09:loc_FFF35D09
  FFF35D0F  7FA8              setpsw  i
  FFF35D11  6601              mov.l   #0, r1
  FFF35D13  02                rts
