; ============================================================================
; Function: sub_FFF5C7D2
; Address:  0xFFF5C7D2 - 0xFFF5CB18 (size=838 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4302B (sub_FFF4301D) [Code_Near_Call]
; Callees (23):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF54DE3 (sub_FFF54DE3) [Code_Near_Call]
;   -> 0xFFF54DEE (sub_FFF54DEE) [Code_Near_Call]
;   -> 0xFFF5C672 (sub_FFF5C672) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5B3F8 (sub_FFF5B3F8) [Code_Near_Call]
;   -> 0xFFF7BCA1 (sub_FFF7BCA1) [Code_Near_Call]
;   -> 0xFFF5B448 (sub_FFF5B448) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF5B46D (sub_FFF5B46D) [Code_Near_Call]
;   -> 0xFFF7BC64 (sub_FFF7BC64) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF5B41C (sub_FFF5B41C) [Code_Near_Call]
;   -> 0xFFF7BB78 (sub_FFF7BB78) [Code_Near_Call]
;   -> 0xFFF5C69E (sub_FFF5C69E) [Code_Near_Call]
;   -> 0xFFF57BF7 (sub_FFF57BF7) [Code_Near_Call]
;   -> 0xFFF57C08 (sub_FFF57C08) [Code_Near_Call]
;   -> 0xFFF54111 (sub_FFF54111) [Code_Near_Call]
;   -> 0xFFF7BCD1 (sub_FFF7BCD1) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF5C79E (sub_FFF5C79E) [Code_Near_Call]
; ============================================================================

sub_FFF5C7D2:
  ; XREF IN: 0xFFF4302B(Code_Near_Call)
  FFF5C7D2  6E6D              pushm   r6-r13
  FFF5C7D4  7100E4            add     #-1Ch, sp, sp
  FFF5C7D7  055F86FF          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF5C7DB  EF16              mov.l   r1, r6
  FFF5C7DD  051A95FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5C7E1  6106              cmp     #0, r6
  FFF5C7E3  2014              beq.b   loc_FFF5C7F7  ; XREF OUT: 0xFFF5C7F7:loc_FFF5C7F7
  FFF5C7E5  EF01              mov.l   sp, r1
  FFF5C7E7  EF62              mov.l   r6, r2
  FFF5C7E9  05FA85FF          bsr.a   sub_FFF54DE3  ; XREF OUT: 0xFFF54DE3:sub_FFF54DE3
  FFF5C7ED  71010C            add     #1Ch+var_10, sp, r1
  FFF5C7F0  EF62              mov.l   r6, r2
  FFF5C7F2  05FC85FF          bsr.a   sub_FFF54DEE  ; XREF OUT: 0xFFF54DEE:sub_FFF54DEE
  FFF5C7F6  09                bra.s   loc_FFF5C7FF  ; XREF OUT: 0xFFF5C7FF:loc_FFF5C7FF
loc_FFF5C7F7:
  ; XREF IN: 0xFFF5C7E3(Code_Near_Jump)
  FFF5C7F7  71020C            add     #1Ch+var_10, sp, r2
  FFF5C7FA  EF01              mov.l   sp, r1
  FFF5C7FC  3976FE            bsr.w   sub_FFF5C672  ; XREF OUT: 0xFFF5C672:sub_FFF5C672
loc_FFF5C7FF:
  ; XREF IN: 0xFFF5C7F6(Code_Near_Jump)
  FFF5C7FF  051595FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5C803  EF01              mov.l   sp, r1
  FFF5C805  05F3EBFF          bsr.a   sub_FFF5B3F8  ; XREF OUT: 0xFFF5B3F8:sub_FFF5B3F8
  FFF5C809  0598F401          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C80D  EF17              mov.l   r1, r7
  FFF5C80F  710104            add     #1Ch+var_18, sp, r1
  FFF5C812  EF26              mov.l   r2, r6
  FFF5C814  0534ECFF          bsr.a   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5C818  0589F401          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C81C  6603              mov.l   #0, r3
  FFF5C81E  FB420088C340      mov.l   #40C38800h, r4
  FFF5C824  0505EF01          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5C828  EF13              mov.l   r1, r3
  FFF5C82A  EF24              mov.l   r2, r4
  FFF5C82C  EF62              mov.l   r6, r2
  FFF5C82E  EF71              mov.l   r7, r1
  FFF5C830  050BF001          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C834  EF17              mov.l   r1, r7
  FFF5C836  B201              movu.b  1Ch+var_14[sp], r1
  FFF5C838  EF26              mov.l   r2, r6
  FFF5C83A  0533ECFF          bsr.a   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5C83E  0526F401          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C842  EF13              mov.l   r1, r3
  FFF5C844  EF24              mov.l   r2, r4
  FFF5C846  EF62              mov.l   r6, r2
  FFF5C848  EF71              mov.l   r7, r1
  FFF5C84A  050FF501          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C84E  FB5240130000      mov.l   #byte_1340, r5  ; XREF OUT: 0x00001340:byte_1340
  FFF5C854  E352              mov.l   r2, [r5]
  FFF5C856  A059              mov.l   r1, 4[r5]
  FFF5C858  71010C            add     #1Ch+var_10, sp, r1
  FFF5C85B  05C1EBFF          bsr.a   sub_FFF5B41C  ; XREF OUT: 0xFFF5B41C:sub_FFF5B41C
  FFF5C85F  0542F401          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C863  EF17              mov.l   r1, r7
  FFF5C865  710111            add     #1Ch+var_B, sp, r1
  FFF5C868  EF26              mov.l   r2, r6
  FFF5C86A  05DEEBFF          bsr.a   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5C86E  0533F401          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C872  6603              mov.l   #0, r3
  FFF5C874  FB420088C340      mov.l   #40C38800h, r4
  FFF5C87A  05AFEE01          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5C87E  EF13              mov.l   r1, r3
  FFF5C880  EF24              mov.l   r2, r4
  FFF5C882  EF62              mov.l   r6, r2
  FFF5C884  EF71              mov.l   r7, r1
  FFF5C886  05B5EF01          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C88A  EF17              mov.l   r1, r7
  FFF5C88C  B509              movu.b  1Ch+var_7[sp], r1
  FFF5C88E  EF26              mov.l   r2, r6
  FFF5C890  05DDEBFF          bsr.a   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5C894  05D0F301          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C898  EF13              mov.l   r1, r3
  FFF5C89A  EF24              mov.l   r2, r4
  FFF5C89C  EF62              mov.l   r6, r2
  FFF5C89E  EF71              mov.l   r7, r1
  FFF5C8A0  05B9F401          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C8A4  FB6248130000      mov.l   #byte_1348, r6  ; XREF OUT: 0x00001348:byte_1348
  FFF5C8AA  E362              mov.l   r2, [r6]
  FFF5C8AC  A069              mov.l   r1, 4[r6]
  FFF5C8AE  6603              mov.l   #0, r3
  FFF5C8B0  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF5C8B6  05C2F201          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF5C8BA  6101              cmp     #0, r1
  FFF5C8BC  2016              beq.b   loc_FFF5C8D2  ; XREF OUT: 0xFFF5C8D2:loc_FFF5C8D2
  FFF5C8BE  EC62              mov.l   [r6], r2
  FFF5C8C0  A869              mov.l   4[r6], r1
  FFF5C8C2  6603              mov.l   #0, r3
  FFF5C8C4  FB420018D540      mov.l   #40D51800h, r4
  FFF5C8CA  0571EF01          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C8CE  E362              mov.l   r2, [r6]
  FFF5C8D0  A069              mov.l   r1, 4[r6]
loc_FFF5C8D2:
  ; XREF IN: 0xFFF5C8BC(Code_Near_Jump)
  FFF5C8D2  660A              mov.l   #0, r10
  FFF5C8D4  FB6226150100      mov.l   #byte_11526, r6  ; XREF OUT: 0x00011526:byte_11526
  FFF5C8DA  39C4FD            bsr.w   sub_FFF5C69E  ; XREF OUT: 0xFFF5C69E:sub_FFF5C69E
  FFF5C8DD  C36A              mov.b   r10, [r6]
  FFF5C8DF  F9020644140100    mov.l   #byte_11444, 1Ch+var_4[sp]  ; XREF OUT: 0x00011444:byte_11444
  FFF5C8E6  FBC22CFF0000      mov.l   #byte_FF2C, r12  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C8EC  FBB2B8090100      mov.l   #byte_109B8, r11  ; XREF OUT: 0x000109B8:byte_109B8
loc_FFF5C8F2:
  ; XREF IN: 0xFFF5CAF0(Code_Near_Jump)
  FFF5C8F2  58C5              movu.b  [r12], r5
  FFF5C8F4  7555FF            cmp     #-1, r5
  FFF5C8F7  3AE301            beq.w   loc_FFF5CADA  ; XREF OUT: 0xFFF5CADA:loc_FFF5CADA
  FFF5C8FA  EF51              mov.l   r5, r1
  FFF5C8FC  05A5F301          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C900  6603              mov.l   #0, r3
  FFF5C902  FB4200004E40      mov.l   #404E0000h, r4
  FFF5C908  0551F401          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C90C  EF17              mov.l   r1, r7
  FFF5C90E  59C101            movu.b  1[r12], r1
  FFF5C911  EF26              mov.l   r2, r6
  FFF5C913  6C81              shll    #8, r1
  FFF5C915  49C102            add     2[r12], r1
  FFF5C918  054CF301          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C91C  6603              mov.l   #0, r3
  FFF5C91E  FB4200408F40      mov.l   #408F4000h, r4
  FFF5C924  0505EE01          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5C928  EF13              mov.l   r1, r3
  FFF5C92A  EF24              mov.l   r2, r4
  FFF5C92C  EF62              mov.l   r6, r2
  FFF5C92E  EF71              mov.l   r7, r1
  FFF5C930  050BEF01          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C934  FB9230130000      mov.l   #byte_1330, r9  ; XREF OUT: 0x00001330:byte_1330
  FFF5C93A  E79101            mov.l   r1, 4[r9]
  FFF5C93D  58B1              movu.b  [r11], r1
  FFF5C93F  E392              mov.l   r2, [r9]
  FFF5C941  0560F301          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5C945  6603              mov.l   #0, r3
  FFF5C947  FB4200004E40      mov.l   #404E0000h, r4
  FFF5C94D  050CF401          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C951  EF16              mov.l   r1, r6
  FFF5C953  59B101            movu.b  1[r11], r1
  FFF5C956  EF27              mov.l   r2, r7
  FFF5C958  6C81              shll    #8, r1
  FFF5C95A  49B102            add     2[r11], r1
  FFF5C95D  0507F301          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C961  6603              mov.l   #0, r3
  FFF5C963  FB4200408F40      mov.l   #408F4000h, r4
  FFF5C969  05C0ED01          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5C96D  EF13              mov.l   r1, r3
  FFF5C96F  EF24              mov.l   r2, r4
  FFF5C971  EF72              mov.l   r7, r2
  FFF5C973  EF61              mov.l   r6, r1
  FFF5C975  05C6EE01          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C979  FB7238130000      mov.l   #byte_1338, r7  ; XREF OUT: 0x00001338:byte_1338
  FFF5C97F  A079              mov.l   r1, 4[r7]
  FFF5C981  A981              mov.l   1Ch+var_4[sp], r1
  FFF5C983  E372              mov.l   r2, [r7]
  FFF5C985  EFA2              mov.l   r10, r2
  FFF5C987  EC98              mov.l   [r9], r8
  FFF5C989  ED9601            mov.l   4[r9], r6
  FFF5C98C  056BB2FF          bsr.a   sub_FFF57BF7  ; XREF OUT: 0xFFF57BF7:sub_FFF57BF7
  FFF5C990  05D4F201          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C994  EF13              mov.l   r1, r3
  FFF5C996  EF24              mov.l   r2, r4
  FFF5C998  EF82              mov.l   r8, r2
  FFF5C99A  EF61              mov.l   r6, r1
  FFF5C99C  05BDF301          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C9A0  E79101            mov.l   r1, 4[r9]
  FFF5C9A3  A981              mov.l   1Ch+var_4[sp], r1
  FFF5C9A5  E392              mov.l   r2, [r9]
  FFF5C9A7  EFA2              mov.l   r10, r2
  FFF5C9A9  EC78              mov.l   [r7], r8
  FFF5C9AB  A87E              mov.l   4[r7], r6
  FFF5C9AD  055BB2FF          bsr.a   sub_FFF57C08  ; XREF OUT: 0xFFF57C08:sub_FFF57C08
  FFF5C9B1  05B3F201          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5C9B5  EF13              mov.l   r1, r3
  FFF5C9B7  EF24              mov.l   r2, r4
  FFF5C9B9  EF82              mov.l   r8, r2
  FFF5C9BB  EF61              mov.l   r6, r1
  FFF5C9BD  059CF301          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5C9C1  E372              mov.l   r2, [r7]
  FFF5C9C3  A079              mov.l   r1, 4[r7]
  FFF5C9C5  6603              mov.l   #0, r3
  FFF5C9C7  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF5C9CD  05ABF101          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF5C9D1  6101              cmp     #0, r1
  FFF5C9D3  2016              beq.b   loc_FFF5C9E9  ; XREF OUT: 0xFFF5C9E9:loc_FFF5C9E9
  FFF5C9D5  EC72              mov.l   [r7], r2
  FFF5C9D7  A879              mov.l   4[r7], r1
  FFF5C9D9  6603              mov.l   #0, r3
  FFF5C9DB  FB420018D540      mov.l   #40D51800h, r4
  FFF5C9E1  055AEE01          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5C9E5  E372              mov.l   r2, [r7]
  FFF5C9E7  A079              mov.l   r1, 4[r7]
loc_FFF5C9E9:
  ; XREF IN: 0xFFF5C9D3(Code_Near_Jump)
  FFF5C9E9  FBD250130000      mov.l   #byte_1350, r13  ; XREF OUT: 0x00001350:byte_1350
  FFF5C9EF  FB3240130000      mov.l   #byte_1340, r3  ; XREF OUT: 0x00001340:byte_1340
  FFF5C9F5  FB2230130000      mov.l   #byte_1330, r2  ; XREF OUT: 0x00001330:byte_1330
  FFF5C9FB  EFD1              mov.l   r13, r1
  FFF5C9FD  6604              mov.l   #0, r4
  FFF5C9FF  051277FF          bsr.a   sub_FFF54111  ; XREF OUT: 0xFFF54111:sub_FFF54111
  FFF5CA03  FBF250130000      mov.l   #byte_1350, r15  ; XREF OUT: 0x00001350:byte_1350
  FFF5CA09  6606              mov.l   #0, r6
  FFF5CA0B  ECF2              mov.l   [r15], r2
  FFF5CA0D  EDF101            mov.l   4[r15], r1
  FFF5CA10  EF63              mov.l   r6, r3
  FFF5CA12  FB4200005940      mov.l   #40590000h, r4
  FFF5CA18  0541F301          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5CA1C  05B5F201          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF5CA20  EF18              mov.l   r1, r8
  FFF5CA22  FB92C8120000      mov.l   #byte_12C8, r9  ; XREF OUT: 0x000012C8:byte_12C8
loc_FFF5CA28:
  ; XREF IN: 0xFFF5CAD7(Code_Near_Jump)
  FFF5CA28  FDC267            shll    #2, r6, r7
  FFF5CA2B  4B97              add     r9, r7
  FFF5CA2D  068478            cmp     [r7].l, r8
  FFF5CA30  2305              bltu.b  loc_FFF5CA35  ; XREF OUT: 0xFFF5CA35:loc_FFF5CA35
  FFF5CA32  389C00            bra.w   loc_FFF5CACE  ; XREF OUT: 0xFFF5CACE:loc_FFF5CACE
loc_FFF5CA35:
  ; XREF IN: 0xFFF5CA30(Code_Near_Jump)
  FFF5CA35  FBF250130000      mov.l   #byte_1350, r15  ; XREF OUT: 0x00001350:byte_1350
  FFF5CA3B  ECF2              mov.l   [r15], r2
  FFF5CA3D  EDF101            mov.l   4[r15], r1
  FFF5CA40  6603              mov.l   #0, r3
  FFF5CA42  FB4200006440      mov.l   #40640000h, r4
  FFF5CA48  0530F101          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF5CA4C  6101              cmp     #0, r1
  FFF5CA4E  3A8000            beq.w   loc_FFF5CACE  ; XREF OUT: 0xFFF5CACE:loc_FFF5CACE
  FFF5CA51  754213            mov.l   #13h, r2
  FFF5CA54  FB322A130000      mov.l   #byte_132A, r3  ; XREF OUT: 0x0000132A:byte_132A
  FFF5CA5A  719548            add     #48h, r9, r5 ; 'H'
  FFF5CA5D  FB42C4120000      mov.l   #byte_12C4, r4  ; XREF OUT: 0x000012C4:byte_12C4
  FFF5CA63  2E13              bra.b   loc_FFF5CA76  ; XREF OUT: 0xFFF5CA76:loc_FFF5CA76
loc_FFF5CA65:
  ; XREF IN: 0xFFF5CA78(Code_Near_Jump)
  FFF5CA65  D44401            mov.w   [r4], 2[r4]
  FFF5CA68  E45501            mov.l   [r5], 4[r5]
  FFF5CA6B  C43301            mov.b   [r3], 1[r3]
  FFF5CA6E  6024              sub     #2, r4
  FFF5CA70  6045              sub     #4, r5
  FFF5CA72  6013              sub     #1, r3
  FFF5CA74  6012              sub     #1, r2
loc_FFF5CA76:
  ; XREF IN: 0xFFF5CA63(Code_Near_Jump)
  FFF5CA76  4762              cmp     r6, r2
  FFF5CA78  2AED              bgt.b   loc_FFF5CA65  ; XREF OUT: 0xFFF5CA65:loc_FFF5CA65
  FFF5CA7A  FB5258130000      mov.l   #byte_1358, r5  ; XREF OUT: 0x00001358:byte_1358
  FFF5CA80  EC52              mov.l   [r5], r2
  FFF5CA82  A859              mov.l   4[r5], r1
  FFF5CA84  6603              mov.l   #0, r3
  FFF5CA86  EF34              mov.l   r3, r4
  FFF5CA88  0568F101          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5CA8C  6101              cmp     #0, r1
  FFF5CA8E  16                beq.s   loc_FFF5CA94  ; XREF OUT: 0xFFF5CA94:loc_FFF5CA94
  FFF5CA8F  7544FF            mov.l   #-1, r4
  FFF5CA92  2E26              bra.b   loc_FFF5CAB8  ; XREF OUT: 0xFFF5CAB8:loc_FFF5CAB8
loc_FFF5CA94:
  ; XREF IN: 0xFFF5CA8E(Code_Near_Jump)
  FFF5CA94  EDD202            mov.l   8[r13], r2
  FFF5CA97  EDD103            mov.l   0Ch[r13], r1
  FFF5CA9A  0537F201          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF5CA9E  5F15              movu.w  r1, r5
  FFF5CAA0  6C25              shll    #2, r5
  FFF5CAA2  FD74952D          divu    #2Dh, r5 ; '-'
  FFF5CAA6  5B55              movu.b  r5, r5
  FFF5CAA8  FD8154            shlr    #1, r5, r4
  FFF5CAAB  6415              and     #1, r5
  FFF5CAAD  4B54              add     r5, r4
  FFF5CAAF  5B44              movu.b  r4, r4
  FFF5CAB1  755410            cmp     #10h, r4
  FFF5CAB4  2304              bltu.b  loc_FFF5CAB8  ; XREF OUT: 0xFFF5CAB8:loc_FFF5CAB8
  FFF5CAB6  6604              mov.l   #0, r4
loc_FFF5CAB8:
  ; XREF IN: 0xFFF5CA92(Code_Near_Jump), 0xFFF5CAB4(Code_Near_Jump)
  FFF5CAB8  FBF2A0120000      mov.l   #byte_12A0, r15  ; XREF OUT: 0x000012A0:byte_12A0
  FFF5CABE  FB5218130000      mov.l   #byte_1318, r5  ; XREF OUT: 0x00001318:byte_1318
  FFF5CAC4  FE16FA            mov.w   r10, [r6, r15]
  FFF5CAC7  FE0654            mov.b   r4, [r6, r5]
  FFF5CACA  E378              mov.l   r8, [r7]
  FFF5CACC  2E0E              bra.b   loc_FFF5CADA  ; XREF OUT: 0xFFF5CADA:loc_FFF5CADA
loc_FFF5CACE:
  ; XREF IN: 0xFFF5CA32(Code_Near_Jump), 0xFFF5CA4E(Code_Near_Jump)
  FFF5CACE  6216              add     #1, r6
  FFF5CAD0  5B66              movu.b  r6, r6
  FFF5CAD2  755614            cmp     #14h, r6
  FFF5CAD5  2205              bgeu.b  loc_FFF5CADA  ; XREF OUT: 0xFFF5CADA:loc_FFF5CADA
  FFF5CAD7  3851FF            bra.w   loc_FFF5CA28  ; XREF OUT: 0xFFF5CA28:loc_FFF5CA28
loc_FFF5CADA:
  ; XREF IN: 0xFFF5C8F7(Code_Near_Jump), 0xFFF5CACC(Code_Near_Jump), 0xFFF5CAD5(Code_Near_Jump)
  FFF5CADA  621A              add     #1, r10
  FFF5CADC  623B              add     #3, r11
  FFF5CADE  623C              add     #3, r12
  FFF5CAE0  760A8403          cmp     #384h, r10
  FFF5CAE4  280F              bge.b   loc_FFF5CAF3  ; XREF OUT: 0xFFF5CAF3:loc_FFF5CAF3
  FFF5CAE6  FB6226150100      mov.l   #byte_11526, r6  ; XREF OUT: 0x00011526:byte_11526
  FFF5CAEC  5865              movu.b  [r6], r5
  FFF5CAEE  6105              cmp     #0, r5
  FFF5CAF0  3A02FE            beq.w   loc_FFF5C8F2  ; XREF OUT: 0xFFF5C8F2:loc_FFF5C8F2
loc_FFF5CAF3:
  ; XREF IN: 0xFFF5CAE4(Code_Near_Jump)
  FFF5CAF3  050492FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5CAF7  FB6226150100      mov.l   #byte_11526, r6  ; XREF OUT: 0x00011526:byte_11526
  FFF5CAFD  5865              movu.b  [r6], r5
  FFF5CAFF  6105              cmp     #0, r5
  FFF5CB01  16                beq.s   loc_FFF5CB07  ; XREF OUT: 0xFFF5CB07:loc_FFF5CB07
  FFF5CB02  399CFC            bsr.w   sub_FFF5C79E  ; XREF OUT: 0xFFF5C79E:sub_FFF5C79E
  FFF5CB05  2E0C              bra.b   loc_FFF5CB11  ; XREF OUT: 0xFFF5CB11:loc_FFF5CB11
loc_FFF5CB07:
  ; XREF IN: 0xFFF5CB01(Code_Near_Jump)
  FFF5CB07  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF5CB0D  F9448C00          mov.b   #0, 8Ch[r4]
loc_FFF5CB11:
  ; XREF IN: 0xFFF5CB05(Code_Near_Jump)
  FFF5CB11  050392FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5CB15  3F6D0F            rtsd    #3Ch, r6-r13
