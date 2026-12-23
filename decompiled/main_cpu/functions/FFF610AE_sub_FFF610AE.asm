; ============================================================================
; Function: sub_FFF610AE
; Address:  0xFFF610AE - 0xFFF61296 (size=488 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF7A265 (sub_FFF7A265) [Code_Near_Call]
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7644F (sub_FFF7644F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F06F: 'usb0*'
; ============================================================================

sub_FFF610AE:
  ; XREF IN: 0xFFF87710(Data_Offset)
  FFF610AE  6E69              pushm   r6-r9
  FFF610B0  720030FF          add     #-0D0h, sp, sp
  FFF610B4  FB226FF0F9FF      mov.l   #aUsb0, r2; "usb0*"  ; XREF OUT: 0xFFF9F06F:aUsb0
  FFF610BA  EF01              mov.l   sp, r1
  FFF610BC  6663              mov.l   #6, r3
  FFF610BE  7F8F              smovf
  FFF610C0  FB66FF            mov.l   #-1, r6
  FFF610C3  ED0F3C            mov.l   0D0h+arg_C[sp], r15
  FFF610C6  ED083D            mov.l   0D0h+arg_10[sp], r8
  FFF610C9  ED093E            mov.l   0D0h+arg_14[sp], r9
  FFF610CC  ED023B            mov.l   0D0h+arg_8[sp], r2
  FFF610CF  F8F6FF            mov.l   #-1, [r15]
  FFF610D2  F886FF            mov.l   #-1, [r8]
  FFF610D5  F896FF            mov.l   #-1, [r9]
  FFF610D8  EF01              mov.l   sp, r1
  FFF610DA  EF63              mov.l   r6, r3
  FFF610DC  7F87              smovu
  FFF610DE  EF01              mov.l   sp, r1
  FFF610E0  6602              mov.l   #0, r2
  FFF610E2  EF63              mov.l   r6, r3
  FFF610E4  7F80              suntil.b
  FFF610E6  FBE6FE            mov.l   #-2, r14
  FFF610E9  433E              sub     r3, r14
  FFF610EB  7105FF            add     #0D0h+var_D1, sp, r5
  FFF610EE  4BE5              add     r14, r5
  FFF610F0  CC54              mov.b   [r5], r4
  FFF610F2  755461            cmp     #61h, r4 ; 'a'
  FFF610F5  2809              bge.b   loc_FFF610FE  ; XREF OUT: 0xFFF610FE:loc_FFF610FE
  FFF610F7  75542A            cmp     #2Ah, r4 ; '*'
  FFF610FA  2033              beq.b   loc_FFF6112D  ; XREF OUT: 0xFFF6112D:loc_FFF6112D
  FFF610FC  2E1F              bra.b   loc_FFF6111B  ; XREF OUT: 0xFFF6111B:loc_FFF6111B
loc_FFF610FE:
  ; XREF IN: 0xFFF610F5(Code_Near_Jump)
  FFF610FE  75546F            cmp     #6Fh, r4 ; 'o'
  FFF61101  2A1A              bgt.b   loc_FFF6111B  ; XREF OUT: 0xFFF6111B:loc_FFF6111B
  FFF61103  EF01              mov.l   sp, r1
  FFF61105  6602              mov.l   #0, r2
  FFF61107  EF63              mov.l   r6, r3
  FFF61109  7F80              suntil.b
  FFF6110B  FBE6FE            mov.l   #-2, r14
  FFF6110E  433E              sub     r3, r14
  FFF61110  7103FF            add     #0D0h+var_D1, sp, r3
  FFF61113  75442A            mov.l   #2Ah, r4 ; '*'
  FFF61116  FE0E34            mov.b   r4, [r14, r3]
  FFF61119  2E14              bra.b   loc_FFF6112D  ; XREF OUT: 0xFFF6112D:loc_FFF6112D
loc_FFF6111B:
  ; XREF IN: 0xFFF610FC(Code_Near_Jump), 0xFFF61101(Code_Near_Jump)
  FFF6111B  EF01              mov.l   sp, r1
  FFF6111D  6602              mov.l   #0, r2
  FFF6111F  EF63              mov.l   r6, r3
  FFF61121  7F80              suntil.b
  FFF61123  FB225EF0F9FF      mov.l   #unk_FFF9F05E, r2  ; XREF OUT: 0xFFF9F05E:unk_FFF9F05E
  FFF61129  6011              sub     #1, r1
  FFF6112B  7F87              smovu
loc_FFF6112D:
  ; XREF IN: 0xFFF610FA(Code_Near_Jump), 0xFFF61119(Code_Near_Jump)
  FFF6112D  710108            add     #0D0h+var_C8, sp, r1
  FFF61130  754350            mov.l   #50h, r3 ; 'P'
  FFF61133  6602              mov.l   #0, r2
  FFF61135  7F88              sstr.b
  FFF61137  710208            add     #0D0h+var_C8, sp, r2
  FFF6113A  EF01              mov.l   sp, r1
  FFF6113C  05299101          bsr.a   sub_FFF7A265  ; XREF OUT: 0xFFF7A265:sub_FFF7A265
  FFF61140  6101              cmp     #0, r1
  FFF61142  212B              bne.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF61144  B20D              movu.b  0D0h+var_C7[sp], r5
  FFF61146  6115              cmp     #1, r5
  FFF61148  2025              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF6114A  6145              cmp     #4, r5
  FFF6114C  2021              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF6114E  6165              cmp     #6, r5
  FFF61150  201D              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF61152  61C5              cmp     #0Ch, r5
  FFF61154  2019              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF61156  61B5              cmp     #0Bh, r5
  FFF61158  2015              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF6115A  61E5              cmp     #0Eh, r5
  FFF6115C  2011              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF6115E  75551B            cmp     #1Bh, r5
  FFF61161  200C              beq.b   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF61163  75551C            cmp     #1Ch, r5
  FFF61166  17                beq.s   loc_FFF6116D  ; XREF OUT: 0xFFF6116D:loc_FFF6116D
  FFF61167  75551E            cmp     #1Eh, r5
  FFF6116A  3B2201            bne.w   loc_FFF6128C  ; XREF OUT: 0xFFF6128C:loc_FFF6128C
loc_FFF6116D:
  ; XREF IN: 0xFFF61142(Code_Near_Jump), 0xFFF61148(Code_Near_Jump), 0xFFF6114C(Code_Near_Jump), 0xFFF61150(Code_Near_Jump), 0xFFF61154(Code_Near_Jump), 0xFFF61158(Code_Near_Jump), 0xFFF6115C(Code_Near_Jump), 0xFFF61161(Code_Near_Jump), ... (+1)
  FFF6116D  ED013B            mov.l   0D0h+arg_8[sp], r1
  FFF61170  05916C01          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF61174  711600            add     #0, r1, r6
  FFF61177  2805              bge.b   loc_FFF6117C  ; XREF OUT: 0xFFF6117C:loc_FFF6117C
  FFF61179  380E01            bra.w   loc_FFF61287  ; XREF OUT: 0xFFF61287:loc_FFF61287
loc_FFF6117C:
  ; XREF IN: 0xFFF61177(Code_Near_Jump)
  FFF6117C  FDA864            shar    #8, r6, r4
  FFF6117F  5B44              movu.b  r4, r4
  FFF61181  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF61187  6C34              shll    #3, r4
  FFF61189  4B45              add     r4, r5
  FFF6118B  EC57              mov.l   [r5], r7
  FFF6118D  710458            add     #0D0h+var_78, sp, r4
  FFF61190  EC75              mov.l   [r7], r5
  FFF61192  7EA4              push.l  r4
  FFF61194  710460            add     #0D4h+var_74, sp, r4
  FFF61197  7EA4              push.l  r4
  FFF61199  710468            add     #0D8h+var_70, sp, r4
  FFF6119C  71036C            add     #0D8h+var_6C, sp, r3
  FFF6119F  6612              mov.l   #1, r2
  FFF611A1  EF61              mov.l   r6, r1
  FFF611A3  7F15              jsr     r5
  FFF611A5  6280              add     #8, sp
  FFF611A7  6101              cmp     #0, r1
  FFF611A9  3BEA00            bne.w   loc_FFF61293  ; XREF OUT: 0xFFF61293:loc_FFF61293
  FFF611AC  A87D              mov.l   4[r7], r5
  FFF611AE  AE09              mov.l   0D0h+var_6C[sp], r1
  FFF611B0  EF62              mov.l   r6, r2
  FFF611B2  7F15              jsr     r5
  FFF611B4  AD85              mov.l   0D0h+var_78[sp], r5
  FFF611B6  6195              cmp     #9, r5
  FFF611B8  2805              bge.b   loc_FFF611BD  ; XREF OUT: 0xFFF611BD:loc_FFF611BD
  FFF611BA  38C600            bra.w   loc_FFF61280  ; XREF OUT: 0xFFF61280:loc_FFF61280
loc_FFF611BD:
  ; XREF IN: 0xFFF611B8(Code_Near_Jump)
  FFF611BD  61F5              cmp     #0Fh, r5
  FFF611BF  2B05              ble.b   loc_FFF611C4  ; XREF OUT: 0xFFF611C4:loc_FFF611C4
  FFF611C1  38BF00            bra.w   loc_FFF61280  ; XREF OUT: 0xFFF61280:loc_FFF61280
loc_FFF611C4:
  ; XREF IN: 0xFFF611BF(Code_Near_Jump)
  FFF611C4  AD8D              mov.l   0D0h+var_74[sp], r5
  FFF611C6  6105              cmp     #0, r5
  FFF611C8  3AB800            beq.w   loc_FFF61280  ; XREF OUT: 0xFFF61280:loc_FFF61280
  FFF611CB  754634            mov.l   #34h, r6 ; '4'
  FFF611CE  710168            add     #0D0h+var_68, sp, r1
  FFF611D1  EF63              mov.l   r6, r3
  FFF611D3  6602              mov.l   #0, r2
  FFF611D5  7F88              sstr.b
  FFF611D7  F9046801          mov.b   #1, 0D0h+var_68[sp]
  FFF611DB  710268            add     #0D0h+var_68, sp, r2
  FFF611DE  72019C00          add     #0D0h+var_34, sp, r1
  FFF611E2  EF63              mov.l   r6, r3
  FFF611E4  7F8F              smovf
  FFF611E6  72059C00          add     #0D0h+var_34, sp, r5
  FFF611EA  7EA5              push.l  r5
  FFF611EC  AE0A              mov.l   0D4h+var_70[sp], r2
  FFF611EE  AD8B              mov.l   0D4h+var_78[sp], r3
  FFF611F0  AE01              mov.l   0D4h+var_74[sp], r1
  FFF611F2  71046C            add     #0D4h+var_68, sp, r4
  FFF611F5  055A5201          bsr.a   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF611F9  6240              add     #4, sp
  FFF611FB  6101              cmp     #0, r1
  FFF611FD  10                beq.s   loc_FFF61205  ; XREF OUT: 0xFFF61205:loc_FFF61205
  FFF611FE  ED0F3C            mov.l   0D0h+arg_C[sp], r15
  FFF61201  F8F600            mov.l   #0, [r15]
  FFF61204  0F                bra.s   loc_FFF6120B  ; XREF OUT: 0xFFF6120B:loc_FFF6120B
loc_FFF61205:
  ; XREF IN: 0xFFF611FD(Code_Near_Jump)
  FFF61205  ED0F3C            mov.l   0D0h+arg_C[sp], r15
  FFF61208  F8F601            mov.l   #1, [r15]
loc_FFF6120B:
  ; XREF IN: 0xFFF61204(Code_Near_Jump)
  FFF6120B  710168            add     #0D0h+var_68, sp, r1
  FFF6120E  EF63              mov.l   r6, r3
  FFF61210  6602              mov.l   #0, r2
  FFF61212  7F88              sstr.b
  FFF61214  F9046802          mov.b   #2, 0D0h+var_68[sp]
  FFF61218  710268            add     #0D0h+var_68, sp, r2
  FFF6121B  72019C00          add     #0D0h+var_34, sp, r1
  FFF6121F  754334            mov.l   #34h, r3 ; '4'
  FFF61222  7F8F              smovf
  FFF61224  72059C00          add     #0D0h+var_34, sp, r5
  FFF61228  7EA5              push.l  r5
  FFF6122A  AD8B              mov.l   0D4h+var_78[sp], r3
  FFF6122C  AE01              mov.l   0D4h+var_74[sp], r1
  FFF6122E  AE0A              mov.l   0D4h+var_70[sp], r2
  FFF61230  71046C            add     #0D4h+var_68, sp, r4
  FFF61233  051C5201          bsr.a   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF61237  6240              add     #4, sp
  FFF61239  6101              cmp     #0, r1
  FFF6123B  15                beq.s   loc_FFF61240  ; XREF OUT: 0xFFF61240:loc_FFF61240
  FFF6123C  F88600            mov.l   #0, [r8]
  FFF6123F  0C                bra.s   loc_FFF61243  ; XREF OUT: 0xFFF61243:loc_FFF61243
loc_FFF61240:
  ; XREF IN: 0xFFF6123B(Code_Near_Jump)
  FFF61240  F88601            mov.l   #1, [r8]
loc_FFF61243:
  ; XREF IN: 0xFFF6123F(Code_Near_Jump)
  FFF61243  710168            add     #0D0h+var_68, sp, r1
  FFF61246  EF63              mov.l   r6, r3
  FFF61248  6602              mov.l   #0, r2
  FFF6124A  7F88              sstr.b
  FFF6124C  F9046803          mov.b   #3, 0D0h+var_68[sp]
  FFF61250  710268            add     #0D0h+var_68, sp, r2
  FFF61253  72019C00          add     #0D0h+var_34, sp, r1
  FFF61257  754334            mov.l   #34h, r3 ; '4'
  FFF6125A  7F8F              smovf
  FFF6125C  72059C00          add     #0D0h+var_34, sp, r5
  FFF61260  7EA5              push.l  r5
  FFF61262  AD8B              mov.l   0D4h+var_78[sp], r3
  FFF61264  AE01              mov.l   0D4h+var_74[sp], r1
  FFF61266  AE0A              mov.l   0D4h+var_70[sp], r2
  FFF61268  71046C            add     #0D4h+var_68, sp, r4
  FFF6126B  05E45101          bsr.a   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF6126F  6240              add     #4, sp
  FFF61271  6101              cmp     #0, r1
  FFF61273  15                beq.s   loc_FFF61278  ; XREF OUT: 0xFFF61278:loc_FFF61278
  FFF61274  F89600            mov.l   #0, [r9]
  FFF61277  0C                bra.s   loc_FFF6127B  ; XREF OUT: 0xFFF6127B:loc_FFF6127B
loc_FFF61278:
  ; XREF IN: 0xFFF61273(Code_Near_Jump)
  FFF61278  F89601            mov.l   #1, [r9]
loc_FFF6127B:
  ; XREF IN: 0xFFF61277(Code_Near_Jump)
  FFF6127B  6601              mov.l   #0, r1
  FFF6127D  3F6938            rtsd    #0E0h, r6-r9
loc_FFF61280:
  ; XREF IN: 0xFFF611BA(Code_Near_Jump), 0xFFF611C1(Code_Near_Jump), 0xFFF611C8(Code_Near_Jump)
  FFF61280  FB1AEAB9          mov.l   #-4616h, r1
  FFF61284  3F6938            rtsd    #0E0h, r6-r9
loc_FFF61287:
  ; XREF IN: 0xFFF61179(Code_Near_Jump)
  FFF61287  EF61              mov.l   r6, r1
  FFF61289  3F6938            rtsd    #0E0h, r6-r9
loc_FFF6128C:
  ; XREF IN: 0xFFF6116A(Code_Near_Jump)
  FFF6128C  FB1AE7B9          mov.l   #-4619h, r1
  FFF61290  3F6938            rtsd    #0E0h, r6-r9
loc_FFF61293:
  ; XREF IN: 0xFFF611A9(Code_Near_Jump)
  FFF61293  3F6938            rtsd    #0E0h, r6-r9
