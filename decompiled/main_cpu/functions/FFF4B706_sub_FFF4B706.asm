; ============================================================================
; Function: sub_FFF4B706
; Address:  0xFFF4B706 - 0xFFF4B780 (size=122 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF385C9 (sub_FFF385C4) [Code_Near_Jump]
;   <- 0xFFF385DC (sub_FFF385CD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55150 (sub_FFF55150) [Code_Near_Call]
; ============================================================================

sub_FFF4B706:
  ; XREF IN: 0xFFF385C9(Code_Near_Jump), 0xFFF385DC(Code_Near_Call)
  FFF4B706  6E6B              pushm   r6-r11
  FFF4B708  7100F0            add     #-10h, sp, sp
  FFF4B70B  FB32E8340000      mov.l   #byte_34E8, r3  ; XREF OUT: 0x000034E8:byte_34E8
  FFF4B711  5835              movu.b  [r3], r5
  FFF4B713  660A              mov.l   #0, r10
  FFF4B715  5B1B              movu.b  r1, r11
  FFF4B717  6616              mov.l   #1, r6
  FFF4B719  EFA9              mov.l   r10, r9
  FFF4B71B  EFA8              mov.l   r10, r8
  FFF4B71D  EFA7              mov.l   r10, r7
  FFF4B71F  7555FF            cmp     #-1, r5
  FFF4B722  2059              beq.b   loc_FFF4B77B  ; XREF OUT: 0xFFF4B77B:loc_FFF4B77B
  FFF4B724  FB42EC340000      mov.l   #byte_34EC, r4  ; XREF OUT: 0x000034EC:byte_34EC
  FFF4B72A  5845              movu.b  [r4], r5
  FFF4B72C  7555FF            cmp     #-1, r5
  FFF4B72F  202E              beq.b   loc_FFF4B75D  ; XREF OUT: 0xFFF4B75D:loc_FFF4B75D
  FFF4B731  6606              mov.l   #0, r6
  FFF4B733  610B              cmp     #0, r11
  FFF4B735  202C              beq.b   loc_FFF4B761  ; XREF OUT: 0xFFF4B761:loc_FFF4B761
  FFF4B737  EF3A              mov.l   r3, r10
  FFF4B739  EF01              mov.l   sp, r1
  FFF4B73B  754310            mov.l   #10h, r3
  FFF4B73E  754220            mov.l   #20h, r2 ; ' '
  FFF4B741  EF49              mov.l   r4, r9
  FFF4B743  FB82CE340000      mov.l   #byte_34CE, r8  ; XREF OUT: 0x000034CE:byte_34CE
  FFF4B749  FB72D1340000      mov.l   #byte_34D1, r7  ; XREF OUT: 0x000034D1:byte_34D1
  FFF4B74F  7F88              sstr.b
  FFF4B751  EF01              mov.l   sp, r1
  FFF4B753  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4B759  6683              mov.l   #8, r3
  FFF4B75B  7F8F              smovf
loc_FFF4B75D:
  ; XREF IN: 0xFFF4B72F(Code_Near_Jump)
  FFF4B75D  6106              cmp     #0, r6
  FFF4B75F  211C              bne.b   loc_FFF4B77B  ; XREF OUT: 0xFFF4B77B:loc_FFF4B77B
loc_FFF4B761:
  ; XREF IN: 0xFFF4B735(Code_Near_Jump)
  FFF4B761  6040              sub     #4, sp
  FFF4B763  F80400            mov.b   #0, 14h+var_14[sp]
  FFF4B766  7EA7              push.l  r7
  FFF4B768  7EA8              push.l  r8
  FFF4B76A  71020C            add     #1Ch+var_10, sp, r2
  FFF4B76D  EFB1              mov.l   r11, r1
  FFF4B76F  EFA3              mov.l   r10, r3
  FFF4B771  EF94              mov.l   r9, r4
  FFF4B773  05DD9900          bsr.a   sub_FFF55150  ; XREF OUT: 0xFFF55150:sub_FFF55150
  FFF4B777  62C0              add     #0Ch, sp
  FFF4B779  EF16              mov.l   r1, r6
loc_FFF4B77B:
  ; XREF IN: 0xFFF4B722(Code_Near_Jump), 0xFFF4B75F(Code_Near_Jump)
  FFF4B77B  EF61              mov.l   r6, r1
  FFF4B77D  3F6B0A            rtsd    #28h, r6-r11
