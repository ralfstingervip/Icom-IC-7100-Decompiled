; ============================================================================
; Function: sub_FFF2CE54
; Address:  0xFFF2CE54 - 0xFFF2CF83 (size=303 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF390FD (sub_FFF390F8) [Code_Near_Jump]
;   <- 0xFFF39110 (sub_FFF39101) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF48A0F (sub_FFF48A0F) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF55150 (sub_FFF55150) [Code_Near_Call]
; ============================================================================

sub_FFF2CE54:
  ; XREF IN: 0xFFF390FD(Code_Near_Jump), 0xFFF39110(Code_Near_Call)
  FFF2CE54  6E6A              pushm   r6-r10
  FFF2CE56  7100E0            add     #-20h, sp, sp
  FFF2CE59  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2CE5F  59452E            movu.b  2Eh[r4], r5
  FFF2CE62  6609              mov.l   #0, r9
  FFF2CE64  5B1A              movu.b  r1, r10
  FFF2CE66  6616              mov.l   #1, r6
  FFF2CE68  EF98              mov.l   r9, r8
  FFF2CE6A  EF97              mov.l   r9, r7
  FFF2CE6C  6105              cmp     #0, r5
  FFF2CE6E  11                beq.s   loc_FFF2CE77  ; XREF OUT: 0xFFF2CE77:loc_FFF2CE77
  FFF2CE6F  6115              cmp     #1, r5
  FFF2CE71  3A8F00            beq.w   loc_FFF2CF00  ; XREF OUT: 0xFFF2CF00:loc_FFF2CF00
  FFF2CE74  38C000            bra.w   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
loc_FFF2CE77:
  ; XREF IN: 0xFFF2CE6E(Code_Near_Jump)
  FFF2CE77  05527F02          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF2CE7B  6101              cmp     #0, r1
  FFF2CE7D  3AB700            beq.w   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
  FFF2CE80  6606              mov.l   #0, r6
  FFF2CE82  610A              cmp     #0, r10
  FFF2CE84  3AB000            beq.w   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
  FFF2CE87  FB12140B0000      mov.l   #byte_B14, r1  ; XREF OUT: 0x00000B14:byte_B14
  FFF2CE8D  6662              mov.l   #6, r2
  FFF2CE8F  05E1DFFE          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF2CE93  FB92340B0000      mov.l   #byte_B34, r9  ; XREF OUT: 0x00000B34:byte_B34
  FFF2CE99  FB823D0B0000      mov.l   #byte_B3D, r8  ; XREF OUT: 0x00000B3D:byte_B3D
  FFF2CE9F  6101              cmp     #0, r1
  FFF2CEA1  2050              beq.b   loc_FFF2CEF1  ; XREF OUT: 0xFFF2CEF1:loc_FFF2CEF1
  FFF2CEA3  FB121A0B0000      mov.l   #byte_B1A, r1  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF2CEA9  6662              mov.l   #6, r2
  FFF2CEAB  05C5DFFE          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF2CEAF  6101              cmp     #0, r1
  FFF2CEB1  2040              beq.b   loc_FFF2CEF1  ; XREF OUT: 0xFFF2CEF1:loc_FFF2CEF1
  FFF2CEB3  FB22140B0000      mov.l   #byte_B14, r2  ; XREF OUT: 0x00000B14:byte_B14
  FFF2CEB9  EF01              mov.l   sp, r1
  FFF2CEBB  6663              mov.l   #6, r3
  FFF2CEBD  05FDDFFE          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF2CEC1  FB221A0B0000      mov.l   #byte_B1A, r2  ; XREF OUT: 0x00000B1A:byte_B1A
  FFF2CEC7  710104            add     #20h+var_1C, sp, r1
  FFF2CECA  6663              mov.l   #6, r3
  FFF2CECC  05EEDFFE          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF2CED0  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF2CED6  DC55              mov.w   [r5], r5
  FFF2CED8  6355              mul     #5, r5
  FFF2CEDA  6040              sub     #4, sp
  FFF2CEDC  D305              mov.w   r5, 24h+var_24[sp]
  FFF2CEDE  710408            add     #24h+var_1C, sp, r4
  FFF2CEE1  710304            add     #24h+var_20, sp, r3
  FFF2CEE4  710208            add     #24h+var_1C, sp, r2
  FFF2CEE7  710104            add     #24h+var_20, sp, r1
  FFF2CEEA  0512FD02          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF2CEEE  6240              add     #4, sp
  FFF2CEF0  0B                bra.s   loc_FFF2CEF3  ; XREF OUT: 0xFFF2CEF3:loc_FFF2CEF3
loc_FFF2CEF1:
  ; XREF IN: 0xFFF2CEA1(Code_Near_Jump), 0xFFF2CEB1(Code_Near_Jump)
  FFF2CEF1  6617              mov.l   #1, r7
loc_FFF2CEF3:
  ; XREF IN: 0xFFF2CEF0(Code_Near_Jump)
  FFF2CEF3  710108            add     #20h+var_18, sp, r1
  FFF2CEF6  754310            mov.l   #10h, r3
  FFF2CEF9  754220            mov.l   #20h, r2 ; ' '
  FFF2CEFC  7F88              sstr.b
  FFF2CEFE  2E36              bra.b   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
loc_FFF2CF00:
  ; XREF IN: 0xFFF2CE71(Code_Near_Jump)
  FFF2CF00  050FBB01          bsr.a   sub_FFF48A0F  ; XREF OUT: 0xFFF48A0F:sub_FFF48A0F
  FFF2CF04  6101              cmp     #0, r1
  FFF2CF06  202E              beq.b   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
  FFF2CF08  6606              mov.l   #0, r6
  FFF2CF0A  610A              cmp     #0, r10
  FFF2CF0C  2028              beq.b   loc_FFF2CF34  ; XREF OUT: 0xFFF2CF34:loc_FFF2CF34
  FFF2CF0E  710108            add     #20h+var_18, sp, r1
  FFF2CF11  754310            mov.l   #10h, r3
  FFF2CF14  754220            mov.l   #20h, r2 ; ' '
  FFF2CF17  FB92AA0B0000      mov.l   #byte_BAA, r9  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF2CF1D  FB82B30B0000      mov.l   #byte_BB3, r8  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF2CF23  6617              mov.l   #1, r7
  FFF2CF25  7F88              sstr.b
  FFF2CF27  710108            add     #20h+var_18, sp, r1
  FFF2CF2A  FB22A10B0000      mov.l   #byte_BA1, r2  ; XREF OUT: 0x00000BA1:byte_BA1
  FFF2CF30  6693              mov.l   #9, r3
  FFF2CF32  7F8F              smovf
loc_FFF2CF34:
  ; XREF IN: 0xFFF2CE74(Code_Near_Jump), 0xFFF2CE7D(Code_Near_Jump), 0xFFF2CE84(Code_Near_Jump), 0xFFF2CEFE(Code_Near_Jump), 0xFFF2CF06(Code_Near_Jump), 0xFFF2CF0C(Code_Near_Jump)
  FFF2CF34  610A              cmp     #0, r10
  FFF2CF36  2024              beq.b   loc_FFF2CF5A  ; XREF OUT: 0xFFF2CF5A:loc_FFF2CF5A
  FFF2CF38  6107              cmp     #0, r7
  FFF2CF3A  2020              beq.b   loc_FFF2CF5A  ; XREF OUT: 0xFFF2CF5A:loc_FFF2CF5A
  FFF2CF3C  710118            add     #20h+var_8, sp, r1
  FFF2CF3F  059BC600          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF2CF43  C1001A            mov.b   20h+var_6[sp], 20h+var_20[sp]
  FFF2CF46  C5001901          mov.b   20h+var_7[sp], 20h+var_1F[sp]
  FFF2CF4A  C5001802          mov.b   20h+var_8[sp], 20h+var_1E[sp]
  FFF2CF4E  C5001C04          mov.b   20h+var_4[sp], 20h+var_1C[sp]
  FFF2CF52  C5001D05          mov.b   20h+var_3[sp], 20h+var_1B[sp]
  FFF2CF56  C5001E06          mov.b   20h+var_2[sp], 20h+var_1A[sp]
loc_FFF2CF5A:
  ; XREF IN: 0xFFF2CF36(Code_Near_Jump), 0xFFF2CF3A(Code_Near_Jump)
  FFF2CF5A  6106              cmp     #0, r6
  FFF2CF5C  2122              bne.b   loc_FFF2CF7E  ; XREF OUT: 0xFFF2CF7E:loc_FFF2CF7E
  FFF2CF5E  6040              sub     #4, sp
  FFF2CF60  710508            add     #24h+var_1C, sp, r5
  FFF2CF63  F80401            mov.b   #1, 24h+var_24[sp]
  FFF2CF66  7EA5              push.l  r5
  FFF2CF68  710508            add     #28h+var_20, sp, r5
  FFF2CF6B  7EA5              push.l  r5
  FFF2CF6D  710214            add     #2Ch+var_18, sp, r2
  FFF2CF70  EFA1              mov.l   r10, r1
  FFF2CF72  EF93              mov.l   r9, r3
  FFF2CF74  EF84              mov.l   r8, r4
  FFF2CF76  05DA8102          bsr.a   sub_FFF55150  ; XREF OUT: 0xFFF55150:sub_FFF55150
  FFF2CF7A  62C0              add     #0Ch, sp
  FFF2CF7C  EF16              mov.l   r1, r6
loc_FFF2CF7E:
  ; XREF IN: 0xFFF2CF5C(Code_Near_Jump)
  FFF2CF7E  EF61              mov.l   r6, r1
  FFF2CF80  3F6A0D            rtsd    #34h, r6-r10
