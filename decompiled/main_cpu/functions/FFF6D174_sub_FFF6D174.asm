; ============================================================================
; Function: sub_FFF6D174
; Address:  0xFFF6D174 - 0xFFF6D22D (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF430BC (sub_FFF430BC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6D22D (sub_FFF6D22D) [Code_Near_Call]
;   -> 0xFFF6D3AB (sub_FFF6D3AB) [Code_Near_Call]
;   -> 0xFFF6D59D (sub_FFF6D59D) [Code_Near_Call]
;   -> 0xFFF6D6CF (sub_FFF6D6CF) [Code_Near_Call]
;   -> 0xFFF6D77F (sub_FFF6D77F) [Code_Near_Call]
;   -> 0xFFF6D38E (sub_FFF6D38E) [Code_Near_Call]
; ============================================================================

sub_FFF6D174:
  ; XREF IN: 0xFFF430BC(Code_Near_Call)
  FFF6D174  6E67              pushm   r6-r7
  FFF6D176  6040              sub     #4, sp
  FFF6D178  055F0C00          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6D17C  FB72B8200100      mov.l   #byte_120B8, r7  ; XREF OUT: 0x000120B8:byte_120B8
  FFF6D182  5875              movu.b  [r7], r5
  FFF6D184  6105              cmp     #0, r5
  FFF6D186  3BA200            bne.w   loc_FFF6D228  ; XREF OUT: 0xFFF6D228:loc_FFF6D228
  FFF6D189  6101              cmp     #0, r1
  FFF6D18B  2124              bne.b   loc_FFF6D1AF  ; XREF OUT: 0xFFF6D1AF:loc_FFF6D1AF
  FFF6D18D  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D193  F457              btst    #7, [r5].b
  FFF6D195  211A              bne.b   loc_FFF6D1AF  ; XREF OUT: 0xFFF6D1AF:loc_FFF6D1AF
  FFF6D197  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D19D  CC45              mov.b   [r4], r5
  FFF6D19F  6105              cmp     #0, r5
  FFF6D1A1  2A0E              bgt.b   loc_FFF6D1AF  ; XREF OUT: 0xFFF6D1AF:loc_FFF6D1AF
  FFF6D1A3  FB42B7200100      mov.l   #byte_120B7, r4  ; XREF OUT: 0x000120B7:byte_120B7
  FFF6D1A9  5845              movu.b  [r4], r5
  FFF6D1AB  6105              cmp     #0, r5
  FFF6D1AD  207B              beq.b   loc_FFF6D228  ; XREF OUT: 0xFFF6D228:loc_FFF6D228
loc_FFF6D1AF:
  ; XREF IN: 0xFFF6D18B(Code_Near_Jump), 0xFFF6D195(Code_Near_Jump), 0xFFF6D1A1(Code_Near_Jump)
  FFF6D1AF  6606              mov.l   #0, r6
  FFF6D1B1  C306              mov.b   r6, 4+var_4[sp]
  FFF6D1B3  397A00            bsr.w   sub_FFF6D22D  ; XREF OUT: 0xFFF6D22D:sub_FFF6D22D
  FFF6D1B6  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D1BC  CC45              mov.b   [r4], r5
  FFF6D1BE  6105              cmp     #0, r5
  FFF6D1C0  2B4E              ble.b   loc_FFF6D20E  ; XREF OUT: 0xFFF6D20E:loc_FFF6D20E
  FFF6D1C2  6115              cmp     #1, r5
  FFF6D1C4  17                beq.s   loc_FFF6D1CB  ; XREF OUT: 0xFFF6D1CB:loc_FFF6D1CB
  FFF6D1C5  6125              cmp     #2, r5
  FFF6D1C7  2020              beq.b   loc_FFF6D1E7  ; XREF OUT: 0xFFF6D1E7:loc_FFF6D1E7
  FFF6D1C9  2E38              bra.b   loc_FFF6D201  ; XREF OUT: 0xFFF6D201:loc_FFF6D201
loc_FFF6D1CB:
  ; XREF IN: 0xFFF6D1C4(Code_Near_Jump)
  FFF6D1CB  FB32B6200100      mov.l   #byte_120B6, r3  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D1D1  5835              movu.b  [r3], r5
  FFF6D1D3  6125              cmp     #2, r5
  FFF6D1D5  2807              bge.b   loc_FFF6D1DC  ; XREF OUT: 0xFFF6D1DC:loc_FFF6D1DC
  FFF6D1D7  39D401            bsr.w   sub_FFF6D3AB  ; XREF OUT: 0xFFF6D3AB:sub_FFF6D3AB
  FFF6D1DA  EF16              mov.l   r1, r6
loc_FFF6D1DC:
  ; XREF IN: 0xFFF6D1D5(Code_Near_Jump)
  FFF6D1DC  6106              cmp     #0, r6
  FFF6D1DE  212B              bne.b   loc_FFF6D209  ; XREF OUT: 0xFFF6D209:loc_FFF6D209
  FFF6D1E0  EF01              mov.l   sp, r1
  FFF6D1E2  39BB03            bsr.w   sub_FFF6D59D  ; XREF OUT: 0xFFF6D59D:sub_FFF6D59D
  FFF6D1E5  2E1A              bra.b   loc_FFF6D1FF  ; XREF OUT: 0xFFF6D1FF:loc_FFF6D1FF
loc_FFF6D1E7:
  ; XREF IN: 0xFFF6D1C7(Code_Near_Jump)
  FFF6D1E7  FB42BA200100      mov.l   #byte_120BA, r4  ; XREF OUT: 0x000120BA:byte_120BA
  FFF6D1ED  5845              movu.b  [r4], r5
  FFF6D1EF  6601              mov.l   #0, r1
  FFF6D1F1  6105              cmp     #0, r5
  FFF6D1F3  19                bne.s   loc_FFF6D1FC  ; XREF OUT: 0xFFF6D1FC:loc_FFF6D1FC
  FFF6D1F4  FB32B6200100      mov.l   #byte_120B6, r3  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D1FA  5831              movu.b  [r3], r1
loc_FFF6D1FC:
  ; XREF IN: 0xFFF6D1F3(Code_Near_Jump)
  FFF6D1FC  39D304            bsr.w   sub_FFF6D6CF  ; XREF OUT: 0xFFF6D6CF:sub_FFF6D6CF
loc_FFF6D1FF:
  ; XREF IN: 0xFFF6D1E5(Code_Near_Jump)
  FFF6D1FF  EF16              mov.l   r1, r6
loc_FFF6D201:
  ; XREF IN: 0xFFF6D1C9(Code_Near_Jump)
  FFF6D201  6106              cmp     #0, r6
  FFF6D203  1E                bne.s   loc_FFF6D209  ; XREF OUT: 0xFFF6D209:loc_FFF6D209
  FFF6D204  5805              movu.b  4+var_4[sp], r5
  FFF6D206  6105              cmp     #0, r5
  FFF6D208  1E                bne.s   loc_FFF6D20E  ; XREF OUT: 0xFFF6D20E:loc_FFF6D20E
loc_FFF6D209:
  ; XREF IN: 0xFFF6D1DE(Code_Near_Jump), 0xFFF6D203(Code_Near_Jump)
  FFF6D209  EF61              mov.l   r6, r1
  FFF6D20B  397405            bsr.w   sub_FFF6D77F  ; XREF OUT: 0xFFF6D77F:sub_FFF6D77F
loc_FFF6D20E:
  ; XREF IN: 0xFFF6D1C0(Code_Near_Jump), 0xFFF6D208(Code_Near_Jump)
  FFF6D20E  398001            bsr.w   sub_FFF6D38E  ; XREF OUT: 0xFFF6D38E:sub_FFF6D38E
  FFF6D211  FB42B7200100      mov.l   #byte_120B7, r4  ; XREF OUT: 0x000120B7:byte_120B7
  FFF6D217  5845              movu.b  [r4], r5
  FFF6D219  6105              cmp     #0, r5
  FFF6D21B  200D              beq.b   loc_FFF6D228  ; XREF OUT: 0xFFF6D228:loc_FFF6D228
  FFF6D21D  F84400            mov.b   #0, [r4]
  FFF6D220  F87401            mov.b   #1, [r7]
  FFF6D223  6601              mov.l   #0, r1
  FFF6D225  39AA04            bsr.w   sub_FFF6D6CF  ; XREF OUT: 0xFFF6D6CF:sub_FFF6D6CF
loc_FFF6D228:
  ; XREF IN: 0xFFF6D186(Code_Near_Jump), 0xFFF6D1AD(Code_Near_Jump), 0xFFF6D21B(Code_Near_Jump)
  FFF6D228  5871              movu.b  [r7], r1
  FFF6D22A  3F6703            rtsd    #0Ch, r6-r7
