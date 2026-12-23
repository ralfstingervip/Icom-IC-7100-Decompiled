; ============================================================================
; Function: sub_FFF423C3
; Address:  0xFFF423C3 - 0xFFF42500 (size=317 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D51 (sub_FFF28C7C) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF1ECF1 (sub_FFF1ECF1) [Code_Near_Call]
;   -> 0xFFF10EC9 (sub_FFF10EC9) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF42500 (sub_FFF42500) [Code_Near_Call]
;   -> 0xFFF407DA (sub_FFF407DA) [Code_Near_Call]
;   -> 0xFFF407D6 (sub_FFF407D6) [Code_Near_Call]
;   -> 0xFFF407D2 (sub_FFF407D2) [Code_Near_Call]
;   -> 0xFFF42566 (sub_FFF42566) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF3AA82 (sub_FFF3AA82) [Code_Near_Call]
;   -> 0xFFF3AAAF (sub_FFF3AAAF) [Code_Near_Call]
; ============================================================================

sub_FFF423C3:
  ; XREF IN: 0xFFF28D51(Code_Near_Call)
  FFF423C3  6E67              pushm   r6-r7
  FFF423C5  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF423CB  F57232            btst    #2, 32h[r7].b
  FFF423CE  3A2F01            beq.w   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
  FFF423D1  0520C9FD          bsr.a   sub_FFF1ECF1  ; XREF OUT: 0xFFF1ECF1:sub_FFF1ECF1
  FFF423D5  6101              cmp     #0, r1
  FFF423D7  3B2601            bne.w   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
  FFF423DA  05EFEAFC          bsr.a   sub_FFF10EC9  ; XREF OUT: 0xFFF10EC9:sub_FFF10EC9
  FFF423DE  6101              cmp     #0, r1
  FFF423E0  3B1D01            bne.w   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
  FFF423E3  05F349FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF423E7  6101              cmp     #0, r1
  FFF423E9  3B1401            bne.w   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
  FFF423EC  6611              mov.l   #1, r1
  FFF423EE  053C1400          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF423F2  6101              cmp     #0, r1
  FFF423F4  3B0901            bne.w   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
  FFF423F7  FB221DD90000      mov.l   #byte_D91D, r2  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF423FD  5825              movu.b  [r2], r5
  FFF423FF  6606              mov.l   #0, r6
  FFF42401  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF42407  6105              cmp     #0, r5
  FFF42409  3BB800            bne.w   loc_FFF424C1  ; XREF OUT: 0xFFF424C1:loc_FFF424C1
  FFF4240C  5845              movu.b  [r4], r5
  FFF4240E  6105              cmp     #0, r5
  FFF42410  14                beq.s   loc_FFF42414  ; XREF OUT: 0xFFF42414:loc_FFF42414
  FFF42411  39EF00            bsr.w   sub_FFF42500  ; XREF OUT: 0xFFF42500:sub_FFF42500
loc_FFF42414:
  ; XREF IN: 0xFFF42410(Code_Near_Jump)
  FFF42414  FB321ED90000      mov.l   #byte_D91E, r3  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF4241A  5835              movu.b  [r3], r5
  FFF4241C  6105              cmp     #0, r5
  FFF4241E  2139              bne.b   loc_FFF42457  ; XREF OUT: 0xFFF42457:loc_FFF42457
  FFF42420  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF42426  5845              movu.b  [r4], r5
  FFF42428  6105              cmp     #0, r5
  FFF4242A  201F              beq.b   loc_FFF42449  ; XREF OUT: 0xFFF42449:loc_FFF42449
  FFF4242C  597532            movu.b  32h[r7], r5
  FFF4242F  F83401            mov.b   #1, [r3]
  FFF42432  6435              and     #3, r5
  FFF42434  6125              cmp     #2, r5
  FFF42436  10                beq.s   loc_FFF4243E  ; XREF OUT: 0xFFF4243E:loc_FFF4243E
  FFF42437  05A3E3FF          bsr.a   sub_FFF407DA  ; XREF OUT: 0xFFF407DA:sub_FFF407DA
  FFF4243B  388000            bra.w   loc_FFF424BB  ; XREF OUT: 0xFFF424BB:loc_FFF424BB
loc_FFF4243E:
  ; XREF IN: 0xFFF42436(Code_Near_Jump)
  FFF4243E  FB525DDA0000      mov.l   #byte_DA5D, r5  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF42444  F85400            mov.b   #0, [r5]
  FFF42447  2E74              bra.b   loc_FFF424BB  ; XREF OUT: 0xFFF424BB:loc_FFF424BB
loc_FFF42449:
  ; XREF IN: 0xFFF4242A(Code_Near_Jump)
  FFF42449  FB4224DA0000      mov.l   #byte_DA24, r4  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF4244F  B04D              movu.b  1[r4], r5
  FFF42451  61A5              cmp     #0Ah, r5
  FFF42453  2866              bge.b   loc_FFF424B9  ; XREF OUT: 0xFFF424B9:loc_FFF424B9
  FFF42455  2E66              bra.b   loc_FFF424BB  ; XREF OUT: 0xFFF424BB:loc_FFF424BB
loc_FFF42457:
  ; XREF IN: 0xFFF4241E(Code_Near_Jump)
  FFF42457  597532            movu.b  32h[r7], r5
  FFF4245A  6435              and     #3, r5
  FFF4245C  6125              cmp     #2, r5
  FFF4245E  11                beq.s   loc_FFF42467  ; XREF OUT: 0xFFF42467:loc_FFF42467
  FFF4245F  0577E3FF          bsr.a   sub_FFF407D6  ; XREF OUT: 0xFFF407D6:sub_FFF407D6
  FFF42463  6181              cmp     #8, r1
  FFF42465  2818              bge.b   loc_FFF4247D  ; XREF OUT: 0xFFF4247D:loc_FFF4247D
loc_FFF42467:
  ; XREF IN: 0xFFF4245E(Code_Near_Jump)
  FFF42467  597532            movu.b  32h[r7], r5
  FFF4246A  6435              and     #3, r5
  FFF4246C  6125              cmp     #2, r5
  FFF4246E  214D              bne.b   loc_FFF424BB  ; XREF OUT: 0xFFF424BB:loc_FFF424BB
  FFF42470  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF42476  5845              movu.b  [r4], r5
  FFF42478  755522            cmp     #22h, r5 ; '"'
  FFF4247B  2340              bltu.b  loc_FFF424BB  ; XREF OUT: 0xFFF424BB:loc_FFF424BB
loc_FFF4247D:
  ; XREF IN: 0xFFF42465(Code_Near_Jump)
  FFF4247D  0555E3FF          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF42481  6101              cmp     #0, r1
  FFF42483  2036              beq.b   loc_FFF424B9  ; XREF OUT: 0xFFF424B9:loc_FFF424B9
  FFF42485  39E100            bsr.w   sub_FFF42566  ; XREF OUT: 0xFFF42566:sub_FFF42566
  FFF42488  6631              mov.l   #3, r1
  FFF4248A  054637FC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF4248E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF42494  5A454001          movu.b  140h[r4], r5
  FFF42498  6105              cmp     #0, r5
  FFF4249A  1F                bne.s   loc_FFF424A1  ; XREF OUT: 0xFFF424A1:loc_FFF424A1
  FFF4249B  3908FF            bsr.w   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF4249E  3F6702            rtsd    #8, r6-r7
loc_FFF424A1:
  ; XREF IN: 0xFFF4249A(Code_Near_Jump)
  FFF424A1  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF424A7  FB221DD90000      mov.l   #byte_D91D, r2  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF424AD  3C5100            mov.b   #0, 1[r5]
  FFF424B0  F85400            mov.b   #0, [r5]
  FFF424B3  F82401            mov.b   #1, [r2]
  FFF424B6  3F6702            rtsd    #8, r6-r7
loc_FFF424B9:
  ; XREF IN: 0xFFF42453(Code_Near_Jump), 0xFFF42483(Code_Near_Jump)
  FFF424B9  6626              mov.l   #2, r6
loc_FFF424BB:
  ; XREF IN: 0xFFF4243B(Code_Near_Jump), 0xFFF42447(Code_Near_Jump), 0xFFF42455(Code_Near_Jump), 0xFFF4246E(Code_Near_Jump), 0xFFF4247B(Code_Near_Jump)
  FFF424BB  6126              cmp     #2, r6
  FFF424BD  203D              beq.b   loc_FFF424FA  ; XREF OUT: 0xFFF424FA:loc_FFF424FA
  FFF424BF  2E3E              bra.b   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
loc_FFF424C1:
  ; XREF IN: 0xFFF42409(Code_Near_Jump)
  FFF424C1  5845              movu.b  [r4], r5
  FFF424C3  6105              cmp     #0, r5
  FFF424C5  13                beq.s   loc_FFF424C8  ; XREF OUT: 0xFFF424C8:loc_FFF424C8
  FFF424C6  6616              mov.l   #1, r6
loc_FFF424C8:
  ; XREF IN: 0xFFF424C5(Code_Near_Jump)
  FFF424C8  05BA85FF          bsr.a   sub_FFF3AA82  ; XREF OUT: 0xFFF3AA82:sub_FFF3AA82
  FFF424CC  6101              cmp     #0, r1
  FFF424CE  2127              bne.b   loc_FFF424F5  ; XREF OUT: 0xFFF424F5:loc_FFF424F5
  FFF424D0  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF424D6  5845              movu.b  [r4], r5
  FFF424D8  6105              cmp     #0, r5
  FFF424DA  2014              beq.b   loc_FFF424EE  ; XREF OUT: 0xFFF424EE:loc_FFF424EE
  FFF424DC  05F6E2FF          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF424E0  6101              cmp     #0, r1
  FFF424E2  200C              beq.b   loc_FFF424EE  ; XREF OUT: 0xFFF424EE:loc_FFF424EE
  FFF424E4  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF424EA  F85400            mov.b   #0, [r5]
  FFF424ED  0A                bra.s   loc_FFF424F7  ; XREF OUT: 0xFFF424F7:loc_FFF424F7
loc_FFF424EE:
  ; XREF IN: 0xFFF424DA(Code_Near_Jump), 0xFFF424E2(Code_Near_Jump)
  FFF424EE  05C185FF          bsr.a   sub_FFF3AAAF  ; XREF OUT: 0xFFF3AAAF:sub_FFF3AAAF
  FFF424F2  6101              cmp     #0, r1
  FFF424F4  13                beq.s   loc_FFF424F7  ; XREF OUT: 0xFFF424F7:loc_FFF424F7
loc_FFF424F5:
  ; XREF IN: 0xFFF424CE(Code_Near_Jump)
  FFF424F5  6616              mov.l   #1, r6
loc_FFF424F7:
  ; XREF IN: 0xFFF424ED(Code_Near_Jump), 0xFFF424F4(Code_Near_Jump)
  FFF424F7  6106              cmp     #0, r6
  FFF424F9  14                beq.s   loc_FFF424FD  ; XREF OUT: 0xFFF424FD:loc_FFF424FD
loc_FFF424FA:
  ; XREF IN: 0xFFF424BD(Code_Near_Jump)
  FFF424FA  390600            bsr.w   sub_FFF42500  ; XREF OUT: 0xFFF42500:sub_FFF42500
loc_FFF424FD:
  ; XREF IN: 0xFFF423CE(Code_Near_Jump), 0xFFF423D7(Code_Near_Jump), 0xFFF423E0(Code_Near_Jump), 0xFFF423E9(Code_Near_Jump), 0xFFF423F4(Code_Near_Jump), 0xFFF424BF(Code_Near_Jump), 0xFFF424F9(Code_Near_Jump)
  FFF424FD  3F6702            rtsd    #8, r6-r7
