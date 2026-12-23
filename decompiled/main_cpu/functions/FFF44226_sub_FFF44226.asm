; ============================================================================
; Function: sub_FFF44226
; Address:  0xFFF44226 - 0xFFF442C2 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF442E8 (sub_FFF442C2) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4EE84 (sub_FFF4EE84) [Code_Near_Call]
;   -> 0xFFF4EE8D (sub_FFF4EE8D) [Code_Near_Call]
;   -> 0xFFF45506 (sub_FFF45506) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF6F48C (sub_FFF6F48C) [Code_Near_Call]
; ============================================================================

sub_FFF44226:
  ; XREF IN: 0xFFF442E8(Code_Near_Call)
  FFF44226  7EA6              push.l  r6
  FFF44228  055CAC00          bsr.a   sub_FFF4EE84  ; XREF OUT: 0xFFF4EE84:sub_FFF4EE84
  FFF4422C  FB52E4E90000      mov.l   #byte_E9E4, r5  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF44232  6606              mov.l   #0, r6
  FFF44234  F453              btst    #3, [r5].b
  FFF44236  2173              bne.b   loc_FFF442A9  ; XREF OUT: 0xFFF442A9:loc_FFF442A9
  FFF44238  6101              cmp     #0, r1
  FFF4423A  206F              beq.b   loc_FFF442A9  ; XREF OUT: 0xFFF442A9:loc_FFF442A9
  FFF4423C  6121              cmp     #2, r1
  FFF4423E  2112              bne.b   loc_FFF44250  ; XREF OUT: 0xFFF44250:loc_FFF44250
  FFF44240  054DAC00          bsr.a   sub_FFF4EE8D  ; XREF OUT: 0xFFF4EE8D:sub_FFF4EE8D
  FFF44244  EF16              mov.l   r1, r6
  FFF44246  05C01200          bsr.a   sub_FFF45506  ; XREF OUT: 0xFFF45506:sub_FFF45506
  FFF4424A  4716              cmp     r1, r6
  FFF4424C  205D              beq.b   loc_FFF442A9  ; XREF OUT: 0xFFF442A9:loc_FFF442A9
  FFF4424E  2E51              bra.b   loc_FFF4429F  ; XREF OUT: 0xFFF4429F:loc_FFF4429F
loc_FFF44250:
  ; XREF IN: 0xFFF4423E(Code_Near_Jump)
  FFF44250  6111              cmp     #1, r1
  FFF44252  2149              bne.b   loc_FFF4429B  ; XREF OUT: 0xFFF4429B:loc_FFF4429B
  FFF44254  F455              btst    #5, [r5].b
  FFF44256  2019              beq.b   loc_FFF4426F  ; XREF OUT: 0xFFF4426F:loc_FFF4426F
  FFF44258  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF4425E  FB1296DB0000      mov.l   #byte_DB96, r1  ; XREF OUT: 0x0000DB96:byte_DB96
  FFF44264  6683              mov.l   #8, r3
  FFF44266  05957303          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4426A  6101              cmp     #0, r1
  FFF4426C  1B                bne.s   loc_FFF4426F  ; XREF OUT: 0xFFF4426F:loc_FFF4426F
  FFF4426D  6616              mov.l   #1, r6
loc_FFF4426F:
  ; XREF IN: 0xFFF44256(Code_Near_Jump), 0xFFF4426C(Code_Near_Jump)
  FFF4426F  FB22B6DB0000      mov.l   #byte_DBB6, r2  ; XREF OUT: 0x0000DBB6:byte_DBB6
  FFF44275  FB1272DB0000      mov.l   #byte_DB72, r1  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF4427B  6683              mov.l   #8, r3
  FFF4427D  057E7303          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44281  6101              cmp     #0, r1
  FFF44283  2118              bne.b   loc_FFF4429B  ; XREF OUT: 0xFFF4429B:loc_FFF4429B
  FFF44285  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4428B  FB1272DB0000      mov.l   #byte_DB72, r1  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF44291  66C3              mov.l   #0Ch, r3
  FFF44293  05687303          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44297  6101              cmp     #0, r1
  FFF44299  2110              bne.b   loc_FFF442A9  ; XREF OUT: 0xFFF442A9:loc_FFF442A9
loc_FFF4429B:
  ; XREF IN: 0xFFF44252(Code_Near_Jump), 0xFFF44283(Code_Near_Jump)
  FFF4429B  6106              cmp     #0, r6
  FFF4429D  210C              bne.b   loc_FFF442A9  ; XREF OUT: 0xFFF442A9:loc_FFF442A9
loc_FFF4429F:
  ; XREF IN: 0xFFF4424E(Code_Near_Jump)
  FFF4429F  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF442A5  F05F              bclr    #7, [r5].b
  FFF442A7  2E18              bra.b   loc_FFF442BF  ; XREF OUT: 0xFFF442BF:loc_FFF442BF
loc_FFF442A9:
  ; XREF IN: 0xFFF44236(Code_Near_Jump), 0xFFF4423A(Code_Near_Jump), 0xFFF4424C(Code_Near_Jump), 0xFFF44299(Code_Near_Jump), 0xFFF4429D(Code_Near_Jump)
  FFF442A9  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF442AF  F057              bset    #7, [r5].b
  FFF442B1  05252BFF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF442B5  6101              cmp     #0, r1
  FFF442B7  10                beq.s   loc_FFF442BF  ; XREF OUT: 0xFFF442BF:loc_FFF442BF
  FFF442B8  05D4B102          bsr.a   sub_FFF6F48C  ; XREF OUT: 0xFFF6F48C:sub_FFF6F48C
  FFF442BC  3F6601            rtsd    #4, r6-r6
loc_FFF442BF:
  ; XREF IN: 0xFFF442A7(Code_Near_Jump), 0xFFF442B7(Code_Near_Jump)
  FFF442BF  3F6601            rtsd    #4, r6-r6
