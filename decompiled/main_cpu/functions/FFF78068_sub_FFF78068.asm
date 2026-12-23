; ============================================================================
; Function: sub_FFF78068
; Address:  0xFFF78068 - 0xFFF78099 (size=49 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF78121 (sub_FFF78105) [Code_Near_Call]
;   <- 0xFFF783E6 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78674 (sub_FFF78653) [Code_Near_Call]
;   <- 0xFFF78AFD (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78CB6 (sub_FFF78C7E) [Code_Near_Call]
;   <- 0xFFF78D39 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E7B (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF78F73 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF790D4 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF791D0 (sub_FFF79182) [Code_Near_Call]
;   <- 0xFFF7966B (sub_FFF79655) [Code_Near_Call]
;   <- 0xFFF7969A (sub_FFF79684) [Code_Near_Call]
;   <- 0xFFF796D9 (sub_FFF796BD) [Code_Near_Call]
;   <- 0xFFF79718 (sub_FFF796FC) [Code_Near_Call]
;   <- 0xFFF797E0 (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF798B8 (sub_FFF79885) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
; ============================================================================

sub_FFF78068:
  ; XREF IN: 0xFFF78121(Code_Near_Call), 0xFFF783E6(Code_Near_Call), 0xFFF78674(Code_Near_Call), 0xFFF78AFD(Code_Near_Call), 0xFFF78CB6(Code_Near_Call), 0xFFF78D39(Code_Near_Call), 0xFFF78E7B(Code_Near_Call), 0xFFF78F73(Code_Near_Call), ... (+8)
  FFF78068  6E67              pushm   r6-r7
  FFF7806A  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78070  EC56              mov.l   [r5], r6
  FFF78072  EF17              mov.l   r1, r7
  FFF78074  2E13              bra.b   loc_FFF78087  ; XREF OUT: 0xFFF78087:loc_FFF78087
loc_FFF78076:
  ; XREF IN: 0xFFF7808B(Code_Near_Jump)
  FFF78076  FB1AF5B9          mov.l   #-460Bh, r1
  FFF7807A  6107              cmp     #0, r7
  FFF7807C  211A              bne.b   loc_FFF78096  ; XREF OUT: 0xFFF78096:loc_FFF78096
  FFF7807E  78A4              bset    #0Ah, r4
  FFF78080  A06C              mov.l   r4, 4[r6]
  FFF78082  EF61              mov.l   r6, r1
  FFF78084  3921EE            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
loc_FFF78087:
  ; XREF IN: 0xFFF78074(Code_Near_Jump)
  FFF78087  A86C              mov.l   4[r6], r4
  FFF78089  7C04              btst    #0, r4
  FFF7808B  21EB              bne.b   loc_FFF78076  ; XREF OUT: 0xFFF78076:loc_FFF78076
  FFF7808D  6107              cmp     #0, r7
  FFF7808F  15                beq.s   loc_FFF78094  ; XREF OUT: 0xFFF78094:loc_FFF78094
  FFF78090  7804              bset    #0, r4
  FFF78092  A06C              mov.l   r4, 4[r6]
loc_FFF78094:
  ; XREF IN: 0xFFF7808F(Code_Near_Jump)
  FFF78094  6601              mov.l   #0, r1
loc_FFF78096:
  ; XREF IN: 0xFFF7807C(Code_Near_Jump)
  FFF78096  3F6702            rtsd    #8, r6-r7
