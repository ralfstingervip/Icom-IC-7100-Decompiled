; ============================================================================
; Function: sub_FFF78C7E
; Address:  0xFFF78C7E - 0xFFF78CF9 (size=123 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5FC4D (sub_FFF5FC38) [Code_Near_Call]
;   <- 0xFFF60D77 (sub_FFF60D62) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF789CE (sub_FFF789CE) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF78C7E:
  ; XREF IN: 0xFFF5FC4D(Code_Near_Call), 0xFFF60D77(Code_Near_Call)
  FFF78C7E  6E6A              pushm   r6-r10
  FFF78C80  7100B0            add     #-50h, sp, sp
  FFF78C83  EF39              mov.l   r3, r9
  FFF78C85  EF27              mov.l   r2, r7
  FFF78C87  EF12              mov.l   r1, r2
  FFF78C89  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78C8F  3E0E00            mov.l   #0, 50h+var_18[sp]
  FFF78C92  EF01              mov.l   sp, r1
  FFF78C94  754337            mov.l   #37h, r3 ; '7'
  FFF78C97  EF4A              mov.l   r4, r10
  FFF78C99  EC58              mov.l   [r5], r8
  FFF78C9B  05ED1800          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78C9F  711600            add     #0, r1, r6
  FFF78CA2  214B              bne.b   loc_FFF78CED  ; XREF OUT: 0xFFF78CED:loc_FFF78CED
  FFF78CA4  EF06              mov.l   sp, r6
  FFF78CA6  6117              cmp     #1, r7
  FFF78CA8  234A              bltu.b  loc_FFF78CF2  ; XREF OUT: 0xFFF78CF2:loc_FFF78CF2
  FFF78CAA  6147              cmp     #4, r7
  FFF78CAC  2446              bgtu.b  loc_FFF78CF2  ; XREF OUT: 0xFFF78CF2:loc_FFF78CF2
  FFF78CAE  EC81              mov.l   [r8], r1
  FFF78CB0  05851800          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78CB4  6601              mov.l   #0, r1
  FFF78CB6  39B2F3            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78CB9  AE85              mov.l   50h+arg_0[sp], r5
  FFF78CBB  7EA5              push.l  r5
  FFF78CBD  6605              mov.l   #0, r5
  FFF78CBF  7EA5              push.l  r5
  FFF78CC1  710540            add     #58h+var_18, sp, r5
  FFF78CC4  7EA5              push.l  r5
  FFF78CC6  710548            add     #5Ch+var_14, sp, r5
  FFF78CC9  7EA5              push.l  r5
  FFF78CCB  7629FF01          and     #1FFh, r9
  FFF78CCF  EF93              mov.l   r9, r3
  FFF78CD1  EF61              mov.l   r6, r1
  FFF78CD3  EF72              mov.l   r7, r2
  FFF78CD5  EFA4              mov.l   r10, r4
  FFF78CD7  39F7FC            bsr.w   sub_FFF789CE  ; XREF OUT: 0xFFF789CE:sub_FFF789CE
  FFF78CDA  710010            add     #10h, sp, sp
  FFF78CDD  EF16              mov.l   r1, r6
  FFF78CDF  AB81              mov.l   50h+var_18[sp], r1
  FFF78CE1  6101              cmp     #0, r1
  FFF78CE3  14                beq.s   loc_FFF78CE7  ; XREF OUT: 0xFFF78CE7:loc_FFF78CE7
  FFF78CE4  39B3E1            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF78CE7:
  ; XREF IN: 0xFFF78CE3(Code_Near_Jump)
  FFF78CE7  EC81              mov.l   [r8], r1
  FFF78CE9  05621800          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF78CED:
  ; XREF IN: 0xFFF78CA2(Code_Near_Jump)
  FFF78CED  EF61              mov.l   r6, r1
  FFF78CEF  3F6A19            rtsd    #64h, r6-r10 ; 'd'
loc_FFF78CF2:
  ; XREF IN: 0xFFF78CA8(Code_Near_Jump), 0xFFF78CAC(Code_Near_Jump)
  FFF78CF2  FB1AECB9          mov.l   #-4614h, r1
  FFF78CF6  3F6A19            rtsd    #64h, r6-r10
