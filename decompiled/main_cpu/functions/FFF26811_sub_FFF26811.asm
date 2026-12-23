; ============================================================================
; Function: sub_FFF26811
; Address:  0xFFF26811 - 0xFFF2685D (size=311 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28A91 (sub_FFF288CC) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF123AE (sub_FFF123AE) [Code_Near_Call]
;   -> 0xFFF2685D (sub_FFF2685D) [Code_Near_Call]
;   -> 0xFFF2688F (sub_FFF2688F) [Code_Near_Call]
;   -> 0xFFF26866 (sub_FFF26866) [Code_Near_Call]
;   -> 0xFFF268BA (sub_FFF268BA) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF26811..0xFFF2685D ---
sub_FFF26811:
  ; XREF IN: 0xFFF28A91(Code_Near_Call)
  FFF26811  FB52FAAE0000      mov.l   #byte_AEFA, r5  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF26817  5854              movu.b  [r5], r4
  FFF26819  FB3291B6F9FF      mov.l   #unk_FFF9B691, r3  ; XREF OUT: 0xFFF9B691:unk_FFF9B691
  FFF2681F  FDC145            shll    #1, r4, r5
  FFF26822  FEC532            movu.b  [r5, r3], r2
  FFF26825  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2682B  CB527403          mov.b   r2, 374h[r5]
  FFF2682F  6114              cmp     #1, r4
  FFF26831  2010              beq.b   loc_FFF26841  ; XREF OUT: 0xFFF26841:loc_FFF26841
  FFF26833  6124              cmp     #2, r4
  FFF26835  2011              beq.b   loc_FFF26846  ; XREF OUT: 0xFFF26846:loc_FFF26846
  FFF26837  6134              cmp     #3, r4
  FFF26839  2011              beq.b   loc_FFF2684A  ; XREF OUT: 0xFFF2684A:loc_FFF2684A
  FFF2683B  6154              cmp     #5, r4
  FFF2683D  2011              beq.b   loc_FFF2684E  ; XREF OUT: 0xFFF2684E:loc_FFF2684E
  FFF2683F  2E12              bra.b   loc_FFF26851  ; XREF OUT: 0xFFF26851:loc_FFF26851
loc_FFF26841:
  ; XREF IN: 0xFFF26831(Code_Near_Jump)
  FFF26841  391C00            bsr.w   sub_FFF2685D  ; XREF OUT: 0xFFF2685D:sub_FFF2685D
  FFF26844  2E0D              bra.b   loc_FFF26851  ; XREF OUT: 0xFFF26851:loc_FFF26851
loc_FFF26846:
  ; XREF IN: 0xFFF26835(Code_Near_Jump)
  FFF26846  394900            bsr.w   sub_FFF2688F  ; XREF OUT: 0xFFF2688F:sub_FFF2688F
  FFF26849  08                bra.s   loc_FFF26851  ; XREF OUT: 0xFFF26851:loc_FFF26851
loc_FFF2684A:
  ; XREF IN: 0xFFF26839(Code_Near_Jump)
  FFF2684A  391C00            bsr.w   sub_FFF26866  ; XREF OUT: 0xFFF26866:sub_FFF26866
  FFF2684D  0C                bra.s   loc_FFF26851  ; XREF OUT: 0xFFF26851:loc_FFF26851
loc_FFF2684E:
  ; XREF IN: 0xFFF2683D(Code_Near_Jump)
  FFF2684E  396C00            bsr.w   sub_FFF268BA  ; XREF OUT: 0xFFF268BA:sub_FFF268BA
loc_FFF26851:
  ; XREF IN: 0xFFF2683F(Code_Near_Jump), 0xFFF26844(Code_Near_Jump), 0xFFF26849(Code_Near_Jump), 0xFFF2684D(Code_Near_Jump)
  FFF26851  05E4B4FE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF26855  6101              cmp     #0, r1
  FFF26857  15                beq.s   loc_FFF2685C  ; XREF OUT: 0xFFF2685C:loc_FFF2685C
  FFF26858  04DEB5FE          bra.a   loc_FFF11E36  ; XREF OUT: 0xFFF11E36:loc_FFF11E36
loc_FFF2685C:
  ; XREF IN: 0xFFF26857(Code_Near_Jump)
  FFF2685C  02                rts
; --- Chunk 0xFFF11E36..0xFFF11F21 ---
loc_FFF11E36:
  ; XREF IN: 0xFFF26858(Code_Near_Jump)
  FFF11E36  6E67              pushm   r6-r7
  FFF11E38  FB62382C0000      mov.l   #byte_2C38, r6  ; XREF OUT: 0x00002C38:byte_2C38
  FFF11E3E  B06A              movu.b  1[r6], r2
  FFF11E40  FB42EB85F9FF      mov.l   #unk_FFF985EB, r4  ; XREF OUT: 0xFFF985EB:unk_FFF985EB
  FFF11E46  FEC245            movu.b  [r2, r4], r5
  FFF11E49  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF11E4F  5A348803          movu.b  388h[r3], r4
  FFF11E53  6475              and     #7, r5
  FFF11E55  75241F            and     #1Fh, r4
  FFF11E58  6C55              shll    #5, r5
  FFF11E5A  5754              or      r5, r4
  FFF11E5C  5865              movu.b  [r6], r5
  FFF11E5E  FB7273B50000      mov.l   #byte_B573, r7  ; XREF OUT: 0x0000B573:byte_B573
  FFF11E64  CB348803          mov.b   r4, 388h[r3]
  FFF11E68  F87401            mov.b   #1, [r7]
  FFF11E6B  6115              cmp     #1, r5
  FFF11E6D  FCF2308803        bmeq    #4, 388h[r3].b
  FFF11E72  6132              cmp     #3, r2
  FFF11E74  3A8F00            beq.w   loc_FFF11F03  ; XREF OUT: 0xFFF11F03:loc_FFF11F03
  FFF11E77  6162              cmp     #6, r2
  FFF11E79  212D              bne.b   loc_FFF11EA6  ; XREF OUT: 0xFFF11EA6:loc_FFF11EA6
  FFF11E7B  FB128EB50000      mov.l   #byte_B58E, r1  ; XREF OUT: 0x0000B58E:byte_B58E
  FFF11E81  FB22632C0000      mov.l   #byte_2C63, r2  ; XREF OUT: 0x00002C63:byte_2C63
  FFF11E87  66D3              mov.l   #0Dh, r3
  FFF11E89  7F8F              smovf
  FFF11E8B  FB1279B50000      mov.l   #byte_B579, r1  ; XREF OUT: 0x0000B579:byte_B579
  FFF11E91  FB22712C0000      mov.l   #byte_2C71, r2  ; XREF OUT: 0x00002C71:byte_2C71
  FFF11E97  754314            mov.l   #14h, r3
  FFF11E9A  7F8F              smovf
  FFF11E9C  C5673828          mov.b   38h[r6], 28h[r7]
  FFF11EA0  C5674D1A          mov.b   4Dh[r6], 1Ah[r7]
  FFF11EA4  2E74              bra.b   loc_FFF11F18  ; XREF OUT: 0xFFF11F18:loc_FFF11F18
loc_FFF11EA6:
  ; XREF IN: 0xFFF11E79(Code_Near_Jump)
  FFF11EA6  6142              cmp     #4, r2
  FFF11EA8  15                beq.s   loc_FFF11EAD  ; XREF OUT: 0xFFF11EAD:loc_FFF11EAD
  FFF11EA9  6152              cmp     #5, r2
  FFF11EAB  212D              bne.b   loc_FFF11ED8  ; XREF OUT: 0xFFF11ED8:loc_FFF11ED8
loc_FFF11EAD:
  ; XREF IN: 0xFFF11EA8(Code_Near_Jump)
  FFF11EAD  FB128EB50000      mov.l   #byte_B58E, r1  ; XREF OUT: 0x0000B58E:byte_B58E
  FFF11EB3  FB229C2C0000      mov.l   #byte_2C9C, r2  ; XREF OUT: 0x00002C9C:byte_2C9C
  FFF11EB9  66D3              mov.l   #0Dh, r3
  FFF11EBB  7F8F              smovf
  FFF11EBD  FB1279B50000      mov.l   #byte_B579, r1  ; XREF OUT: 0x0000B579:byte_B579
  FFF11EC3  FB22AA2C0000      mov.l   #byte_2CAA, r2  ; XREF OUT: 0x00002CAA:byte_2CAA
  FFF11EC9  754314            mov.l   #14h, r3
  FFF11ECC  7F8F              smovf
  FFF11ECE  C5677128          mov.b   71h[r6], 28h[r7]
  FFF11ED2  C567861A          mov.b   86h[r6], 1Ah[r7]
  FFF11ED6  2E42              bra.b   loc_FFF11F18  ; XREF OUT: 0xFFF11F18:loc_FFF11F18
loc_FFF11ED8:
  ; XREF IN: 0xFFF11EAB(Code_Near_Jump)
  FFF11ED8  FB128EB50000      mov.l   #byte_B58E, r1  ; XREF OUT: 0x0000B58E:byte_B58E
  FFF11EDE  FB223F2C0000      mov.l   #byte_2C3F, r2  ; XREF OUT: 0x00002C3F:byte_2C3F
  FFF11EE4  66D3              mov.l   #0Dh, r3
  FFF11EE6  7F8F              smovf
  FFF11EE8  FB1279B50000      mov.l   #byte_B579, r1  ; XREF OUT: 0x0000B579:byte_B579
  FFF11EEE  FB224D2C0000      mov.l   #byte_2C4D, r2  ; XREF OUT: 0x00002C4D:byte_2C4D
  FFF11EF4  754314            mov.l   #14h, r3
  FFF11EF7  7F8F              smovf
  FFF11EF9  C5671428          mov.b   14h[r6], 28h[r7]
  FFF11EFD  C567291A          mov.b   29h[r6], 1Ah[r7]
  FFF11F01  2E17              bra.b   loc_FFF11F18  ; XREF OUT: 0xFFF11F18:loc_FFF11F18
loc_FFF11F03:
  ; XREF IN: 0xFFF11E74(Code_Near_Jump)
  FFF11F03  FB1279B50000      mov.l   #byte_B579, r1  ; XREF OUT: 0x0000B579:byte_B579
  FFF11F09  FB22872C0000      mov.l   #byte_2C87, r2  ; XREF OUT: 0x00002C87:byte_2C87
  FFF11F0F  754314            mov.l   #14h, r3
  FFF11F12  7F8F              smovf
  FFF11F14  C567631A          mov.b   63h[r6], 1Ah[r7]
loc_FFF11F18:
  ; XREF IN: 0xFFF11EA4(Code_Near_Jump), 0xFFF11ED6(Code_Near_Jump), 0xFFF11F01(Code_Near_Jump)
  FFF11F18  399604            bsr.w   sub_FFF123AE  ; XREF OUT: 0xFFF123AE:sub_FFF123AE
  FFF11F1B  C77129            mov.b   r1, 29h[r7]
  FFF11F1E  3F6702            rtsd    #8, r6-r7
