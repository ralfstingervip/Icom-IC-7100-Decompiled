; ============================================================================
; Function: sub_FFF1178D
; Address:  0xFFF1178D - 0xFFF118E4 (size=343 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF118E6 (sub_FFF118E4) [Code_Near_Jump]
;   <- 0xFFF118EB (sub_FFF118E9) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF548F6 (sub_FFF548F6) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Call]
;   -> 0xFFF4F944 (sub_FFF4F944) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF5CB18 (sub_FFF5CB18) [Code_Near_Call]
;   -> 0xFFF4ABD3 (sub_FFF4ABD3) [Code_Near_Call]
;   -> 0xFFF122E3 (sub_FFF122E3) [Code_Near_Call]
; ============================================================================

sub_FFF1178D:
  ; XREF IN: 0xFFF118E6(Code_Near_Jump), 0xFFF118EB(Code_Near_Call)
  FFF1178D  7EA6              push.l  r6
  FFF1178F  7100E4            add     #-1Ch, sp, sp
  FFF11792  EF16              mov.l   r1, r6
  FFF11794  FB22280C0000      mov.l   #byte_C28, r2  ; XREF OUT: 0x00000C28:byte_C28
  FFF1179A  EF01              mov.l   sp, r1
  FFF1179C  058C8C03          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF117A0  FB22310C0000      mov.l   #byte_C31, r2  ; XREF OUT: 0x00000C31:byte_C31
  FFF117A6  710104            add     #1Ch+var_18, sp, r1
  FFF117A9  05F68C03          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF117AD  710204            add     #1Ch+var_18, sp, r2
  FFF117B0  EF01              mov.l   sp, r1
  FFF117B2  05443104          bsr.a   sub_FFF548F6  ; XREF OUT: 0xFFF548F6:sub_FFF548F6
  FFF117B6  6611              mov.l   #1, r1
  FFF117B8  5B66              movu.b  r6, r6
  FFF117BA  05053504          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF117BE  6106              cmp     #0, r6
  FFF117C0  3A2101            beq.w   loc_FFF118E1  ; XREF OUT: 0xFFF118E1:loc_FFF118E1
  FFF117C3  05C83104          bsr.a   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
  FFF117C7  FB12628D0000      mov.l   #byte_8D62, r1  ; XREF OUT: 0x00008D62:byte_8D62
  FFF117CD  754310            mov.l   #10h, r3
  FFF117D0  754220            mov.l   #20h, r2 ; ' '
  FFF117D3  7F88              sstr.b
  FFF117D5  FB12440C0000      mov.l   #byte_C44, r1  ; XREF OUT: 0x00000C44:byte_C44
  FFF117DB  0569E103          bsr.a   sub_FFF4F944  ; XREF OUT: 0xFFF4F944:sub_FFF4F944
  FFF117DF  FB42628D0000      mov.l   #byte_8D62, r4  ; XREF OUT: 0x00008D62:byte_8D62
  FFF117E5  3CC001            mov.b   #1, 10h[r4]
  FFF117E8  710108            add     #1Ch+var_14, sp, r1
  FFF117EB  05EF7D02          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF117EF  B281              movu.b  1Ch+var_12[sp], r1
  FFF117F1  05679100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF117F5  8401              mov.b   r1, 1Ch+var_C[sp]
  FFF117F7  B301              movu.b  1Ch+var_10[sp], r1
  FFF117F9  055F9100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF117FD  8409              mov.b   r1, 1Ch+var_B[sp]
  FFF117FF  B309              movu.b  1Ch+var_F[sp], r1
  FFF11801  05579100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF11805  8481              mov.b   r1, 1Ch+var_A[sp]
  FFF11807  B381              movu.b  1Ch+var_E[sp], r1
  FFF11809  054F9100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF1180D  8489              mov.b   r1, 1Ch+var_9[sp]
  FFF1180F  C5001014          mov.b   1Ch+var_C[sp], 1Ch+var_8[sp]
  FFF11813  B209              movu.b  1Ch+var_13[sp], r1
  FFF11815  05439100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF11819  8509              mov.b   r1, 1Ch+var_7[sp]
  FFF1181B  B201              movu.b  1Ch+var_14[sp], r1
  FFF1181D  053B9100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF11821  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF11827  DC55              mov.w   [r5], r5
  FFF11829  8581              mov.b   r1, 1Ch+var_6[sp]
  FFF1182B  7515FB            mul     #-5, r5
  FFF1182E  6040              sub     #4, sp
  FFF11830  D305              mov.w   r5, 20h+var_20[sp]
  FFF11832  710415            add     #20h+var_B, sp, r4
  FFF11835  710318            add     #20h+var_8, sp, r3
  FFF11838  710215            add     #20h+var_B, sp, r2
  FFF1183B  710118            add     #20h+var_8, sp, r1
  FFF1183E  05DAB204          bsr.a   sub_FFF5CB18  ; XREF OUT: 0xFFF5CB18:sub_FFF5CB18
  FFF11842  6240              add     #4, sp
  FFF11844  FB623B0C0000      mov.l   #byte_C3B, r6  ; XREF OUT: 0x00000C3B:byte_C3B
  FFF1184A  5861              movu.b  [r6], r1
  FFF1184C  C5001410          mov.b   1Ch+var_8[sp], 1Ch+var_C[sp]
  FFF11850  7551FF            cmp     #-1, r1
  FFF11853  1D                bne.s   loc_FFF11858  ; XREF OUT: 0xFFF11858:loc_FFF11858
  FFF11854  7541FF            mov.l   #-1, r1
  FFF11857  0D                bra.s   loc_FFF1185C  ; XREF OUT: 0xFFF1185C:loc_FFF1185C
loc_FFF11858:
  ; XREF IN: 0xFFF11853(Code_Near_Jump)
  FFF11858  05009100          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
loc_FFF1185C:
  ; XREF IN: 0xFFF11857(Code_Near_Jump)
  FFF1185C  8601              mov.b   r1, 1Ch+var_4[sp]
  FFF1185E  B069              movu.b  1[r6], r1
  FFF11860  7551FF            cmp     #-1, r1
  FFF11863  1D                bne.s   loc_FFF11868  ; XREF OUT: 0xFFF11868:loc_FFF11868
  FFF11864  7541FF            mov.l   #-1, r1
  FFF11867  0D                bra.s   loc_FFF1186C  ; XREF OUT: 0xFFF1186C:loc_FFF1186C
loc_FFF11868:
  ; XREF IN: 0xFFF11863(Code_Near_Jump)
  FFF11868  05F09000          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
loc_FFF1186C:
  ; XREF IN: 0xFFF11867(Code_Near_Jump)
  FFF1186C  8609              mov.b   r1, 1Ch+var_3[sp]
  FFF1186E  B0E1              movu.b  2[r6], r1
  FFF11870  7551FF            cmp     #-1, r1
  FFF11873  1D                bne.s   loc_FFF11878  ; XREF OUT: 0xFFF11878:loc_FFF11878
  FFF11874  7541FF            mov.l   #-1, r1
  FFF11877  0D                bra.s   loc_FFF1187C  ; XREF OUT: 0xFFF1187C:loc_FFF1187C
loc_FFF11878:
  ; XREF IN: 0xFFF11873(Code_Near_Jump)
  FFF11878  05E09000          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
loc_FFF1187C:
  ; XREF IN: 0xFFF11877(Code_Near_Jump)
  FFF1187C  8681              mov.b   r1, 1Ch+var_2[sp]
  FFF1187E  B0E9              movu.b  3[r6], r1
  FFF11880  7551FF            cmp     #-1, r1
  FFF11883  1D                bne.s   loc_FFF11888  ; XREF OUT: 0xFFF11888:loc_FFF11888
  FFF11884  7541FF            mov.l   #-1, r1
  FFF11887  0D                bra.s   loc_FFF1188C  ; XREF OUT: 0xFFF1188C:loc_FFF1188C
loc_FFF11888:
  ; XREF IN: 0xFFF11883(Code_Near_Jump)
  FFF11888  05D09000          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
loc_FFF1188C:
  ; XREF IN: 0xFFF11887(Code_Near_Jump)
  FFF1188C  8689              mov.b   r1, 1Ch+var_1[sp]
  FFF1188E  710218            add     #1Ch+var_4, sp, r2
  FFF11891  710110            add     #1Ch+var_C, sp, r1
  FFF11894  053F9303          bsr.a   sub_FFF4ABD3  ; XREF OUT: 0xFFF4ABD3:sub_FFF4ABD3
  FFF11898  755178            cmp     #78h, r1 ; 'x'
  FFF1189B  2A1F              bgt.b   loc_FFF118BA  ; XREF OUT: 0xFFF118BA:loc_FFF118BA
  FFF1189D  750188            cmp     #-78h, r1
  FFF118A0  2A09              bgt.b   loc_FFF118A9  ; XREF OUT: 0xFFF118A9:loc_FFF118A9
  FFF118A2  B605              movu.b  1Ch+var_4[sp], r5
  FFF118A4  75551F            cmp     #1Fh, r5
  FFF118A7  2A13              bgt.b   loc_FFF118BA  ; XREF OUT: 0xFFF118BA:loc_FFF118BA
loc_FFF118A9:
  ; XREF IN: 0xFFF118A0(Code_Near_Jump)
  FFF118A9  FB32628D0000      mov.l   #byte_8D62, r3  ; XREF OUT: 0x00008D62:byte_8D62
  FFF118AF  F13311            bset    #3, 11h[r3].b
  FFF118B2  B43D              movu.b  11h[r3], r5
  FFF118B4  64F5              and     #0Fh, r5
  FFF118B6  843D              mov.b   r5, 11h[r3]
  FFF118B8  2E1D              bra.b   loc_FFF118D5  ; XREF OUT: 0xFFF118D5:loc_FFF118D5
loc_FFF118BA:
  ; XREF IN: 0xFFF1189B(Code_Near_Jump), 0xFFF118A7(Code_Near_Jump)
  FFF118BA  FB32628D0000      mov.l   #byte_8D62, r3  ; XREF OUT: 0x00008D62:byte_8D62
  FFF118C0  F13311            bset    #3, 11h[r3].b
  FFF118C3  B43D              movu.b  11h[r3], r5
  FFF118C5  64F5              and     #0Fh, r5
  FFF118C7  753550            or      #50h, r5 ; 'P'
  FFF118CA  843D              mov.b   r5, 11h[r3]
  FFF118CC  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF118D2  3CD900            mov.b   #0, 19h[r5]
loc_FFF118D5:
  ; XREF IN: 0xFFF118B8(Code_Near_Jump)
  FFF118D5  B43D              movu.b  11h[r3], r5
  FFF118D7  7625F800          and     #0F8h, r5
  FFF118DB  843D              mov.b   r5, 11h[r3]
  FFF118DD  05060A00          bsr.a   sub_FFF122E3  ; XREF OUT: 0xFFF122E3:sub_FFF122E3
loc_FFF118E1:
  ; XREF IN: 0xFFF117C0(Code_Near_Jump)
  FFF118E1  3F6608            rtsd    #20h, r6-r6
