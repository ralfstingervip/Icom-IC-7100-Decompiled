; ============================================================================
; Function: sub_FFF143A6
; Address:  0xFFF143A6 - 0xFFF1443A (size=148 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B8A8 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B9F2 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1435A (sub_FFF1435A) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF14378 (sub_FFF14378) [Code_Near_Jump]
; ============================================================================

sub_FFF143A6:
  ; XREF IN: 0xFFF1B8A8(Code_Near_Call), 0xFFF1B9F2(Code_Near_Call)
  FFF143A6  6E6B              pushm   r6-r11
  FFF143A8  FB42B88D0000      mov.l   #byte_8DB8, r4  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF143AE  F84400            mov.b   #0, [r4]
  FFF143B1  FBB230050000      mov.l   #byte_530, r11  ; XREF OUT: 0x00000530:byte_530
loc_FFF143B7:
  ; XREF IN: 0xFFF1441C(Code_Near_Jump)
  FFF143B7  39A3FF            bsr.w   sub_FFF1435A  ; XREF OUT: 0xFFF1435A:sub_FFF1435A
  FFF143BA  EDBA02            mov.l   8[r11], r10
  FFF143BD  ECB9              mov.l   [r11], r9
  FFF143BF  EDB803            mov.l   0Ch[r11], r8
  FFF143C2  2E1E              bra.b   loc_FFF143E0  ; XREF OUT: 0xFFF143E0:loc_FFF143E0
loc_FFF143C4:
  ; XREF IN: 0xFFF143E2(Code_Near_Jump)
  FFF143C4  754620            mov.l   #20h, r6 ; ' '
  FFF143C7  755820            cmp     #20h, r8 ; ' '
  FFF143CA  2204              bgeu.b  loc_FFF143CE  ; XREF OUT: 0xFFF143CE:loc_FFF143CE
  FFF143CC  EF86              mov.l   r8, r6
loc_FFF143CE:
  ; XREF IN: 0xFFF143CA(Code_Near_Jump)
  FFF143CE  5B66              movu.b  r6, r6
  FFF143D0  EFA1              mov.l   r10, r1
  FFF143D2  EF92              mov.l   r9, r2
  FFF143D4  EF63              mov.l   r6, r3
  FFF143D6  05D83100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF143DA  4B6A              add     r6, r10
  FFF143DC  4B69              add     r6, r9
  FFF143DE  4368              sub     r6, r8
loc_FFF143E0:
  ; XREF IN: 0xFFF143C2(Code_Near_Jump)
  FFF143E0  6108              cmp     #0, r8
  FFF143E2  21E2              bne.b   loc_FFF143C4  ; XREF OUT: 0xFFF143C4:loc_FFF143C4
  FFF143E4  ECB9              mov.l   [r11], r9
  FFF143E6  EDB801            mov.l   4[r11], r8
  FFF143E9  EDB703            mov.l   0Ch[r11], r7
  FFF143EC  2E1C              bra.b   loc_FFF14408  ; XREF OUT: 0xFFF14408:loc_FFF14408
loc_FFF143EE:
  ; XREF IN: 0xFFF1440A(Code_Near_Jump)
  FFF143EE  754520            mov.l   #20h, r5 ; ' '
  FFF143F1  755720            cmp     #20h, r7 ; ' '
  FFF143F4  2204              bgeu.b  loc_FFF143F8  ; XREF OUT: 0xFFF143F8:loc_FFF143F8
  FFF143F6  EF75              mov.l   r7, r5
loc_FFF143F8:
  ; XREF IN: 0xFFF143F4(Code_Near_Jump)
  FFF143F8  5B53              movu.b  r5, r3
  FFF143FA  EF81              mov.l   r8, r1
  FFF143FC  EF92              mov.l   r9, r2
  FFF143FE  4337              sub     r3, r7
  FFF14400  EF36              mov.l   r3, r6
  FFF14402  7F8F              smovf
  FFF14404  4B69              add     r6, r9
  FFF14406  4B68              add     r6, r8
loc_FFF14408:
  ; XREF IN: 0xFFF143EC(Code_Near_Jump)
  FFF14408  6107              cmp     #0, r7
  FFF1440A  21E4              bne.b   loc_FFF143EE  ; XREF OUT: 0xFFF143EE:loc_FFF143EE
  FFF1440C  FB42B88D0000      mov.l   #byte_8DB8, r4  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF14412  5845              movu.b  [r4], r5
  FFF14414  6215              add     #1, r5
  FFF14416  C345              mov.b   r5, [r4]
  FFF14418  5B55              movu.b  r5, r5
  FFF1441A  6155              cmp     #5, r5
  FFF1441C  259B              bleu.b  loc_FFF143B7  ; XREF OUT: 0xFFF143B7:loc_FFF143B7
  FFF1441E  FB52B98D0000      mov.l   #byte_8DB9, r5  ; XREF OUT: 0x00008DB9:byte_8DB9
  FFF14424  F05F              bclr    #7, [r5].b
  FFF14426  F84400            mov.b   #0, [r4]
  FFF14429  3931FF            bsr.w   sub_FFF1435A  ; XREF OUT: 0xFFF1435A:sub_FFF1435A
  FFF1442C  FB42CA2C0000      mov.l   #byte_2CCA, r4  ; XREF OUT: 0x00002CCA:byte_2CCA
  FFF14432  F84500            mov.w   #0, [r4]
  FFF14435  6F6B              popm    r6-r11
  FFF14437  3841FF            bra.w   sub_FFF14378  ; XREF OUT: 0xFFF14378:sub_FFF14378
