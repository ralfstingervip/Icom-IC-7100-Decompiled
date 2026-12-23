; ============================================================================
; Function: sub_FFF772ED
; Address:  0xFFF772ED - 0xFFF7736E (size=129 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF720AC (sub_FFF72066) [Code_Near_Call]
;   <- 0xFFF721E6 (sub_FFF72119) [Code_Near_Call]
;   <- 0xFFF721F7 (sub_FFF72119) [Code_Near_Call]
;   <- 0xFFF72355 (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF726A6 (sub_FFF72615) [Code_Near_Call]
;   <- 0xFFF72711 (sub_FFF72615) [Code_Near_Call]
;   <- 0xFFF72968 (sub_FFF72823) [Code_Near_Call]
;   <- 0xFFF72BD3 (sub_FFF72823) [Code_Near_Call]
;   <- 0xFFF72E8B (sub_FFF72E49) [Code_Near_Call]
;   <- 0xFFF73433 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF7346E (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73543 (sub_FFF73486) [Code_Near_Call]
;   <- 0xFFF73622 (sub_FFF7355F) [Code_Near_Call]
;   <- 0xFFF73630 (sub_FFF7355F) [Code_Near_Call]
;   <- 0xFFF736CC (sub_FFF73641) [Code_Near_Call]
;   <- 0xFFF738B1 (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF77A16 (sub_FFF77924) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77A28 (sub_FFF77A28) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF76FC0 (sub_FFF76FC0) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF7724A (sub_FFF7724A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F87E: 'GRP_FS: negative buf ref(dev:0x%x blk:0x%x ref:%d)\n'
; ============================================================================

sub_FFF772ED:
  ; XREF IN: 0xFFF720AC(Code_Near_Call), 0xFFF721E6(Code_Near_Call), 0xFFF721F7(Code_Near_Call), 0xFFF72355(Code_Near_Call), 0xFFF726A6(Code_Near_Call), 0xFFF72711(Code_Near_Call), 0xFFF72968(Code_Near_Call), 0xFFF72BD3(Code_Near_Call), ... (+9)
  FFF772ED  6E67              pushm   r6-r7
  FFF772EF  EC16              mov.l   [r1], r6
  FFF772F1  EF17              mov.l   r1, r7
  FFF772F3  6106              cmp     #0, r6
  FFF772F5  2076              beq.b   loc_FFF7736B  ; XREF OUT: 0xFFF7736B:loc_FFF7736B
  FFF772F7  B964              movu.w  8[r6], r4
  FFF772F9  EF45              mov.l   r4, r5
  FFF772FB  7625100C          and     #0C10h, r5
  FFF772FF  76051004          cmp     #410h, r5
  FFF77303  17                beq.s   loc_FFF7730A  ; XREF OUT: 0xFFF7730A:loc_FFF7730A
  FFF77304  76052004          cmp     #420h, r5
  FFF77308  211A              bne.b   loc_FFF77322  ; XREF OUT: 0xFFF77322:loc_FFF77322
loc_FFF7730A:
  ; XREF IN: 0xFFF77303(Code_Near_Jump)
  FFF7730A  A86D              mov.l   4[r6], r5
  FFF7730C  6115              cmp     #1, r5
  FFF7730E  2114              bne.b   loc_FFF77322  ; XREF OUT: 0xFFF77322:loc_FFF77322
  FFF77310  EC65              mov.l   [r6], r5
  FFF77312  6105              cmp     #0, r5
  FFF77314  2908              blt.b   loc_FFF7731C  ; XREF OUT: 0xFFF7731C:loc_FFF7731C
  FFF77316  EF71              mov.l   r7, r1
  FFF77318  391007            bsr.w   sub_FFF77A28  ; XREF OUT: 0xFFF77A28:sub_FFF77A28
  FFF7731B  0F                bra.s   loc_FFF77322  ; XREF OUT: 0xFFF77322:loc_FFF77322
loc_FFF7731C:
  ; XREF IN: 0xFFF77314(Code_Near_Jump)
  FFF7731C  7624DFFB          and     #-421h, r4
  FFF77320  9164              mov.w   r4, 8[r6]
loc_FFF77322:
  ; XREF IN: 0xFFF77308(Code_Near_Jump), 0xFFF7730E(Code_Near_Jump), 0xFFF7731B(Code_Near_Jump)
  FFF77322  F87600            mov.l   #0, [r7]
  FFF77325  3E7200            mov.l   #0, 8[r7]
  FFF77328  A86D              mov.l   4[r6], r5
  FFF7732A  6015              sub     #1, r5
  FFF7732C  A06D              mov.l   r5, 4[r6]
  FFF7732E  6105              cmp     #0, r5
  FFF77330  2A3B              bgt.b   loc_FFF7736B  ; XREF OUT: 0xFFF7736B:loc_FFF7736B
  FFF77332  6105              cmp     #0, r5
  FFF77334  2818              bge.b   loc_FFF7734C  ; XREF OUT: 0xFFF7734C:loc_FFF7734C
  FFF77336  7EA5              push.l  r5
  FFF77338  F56A04            push.l  10h[r6]
  FFF7733B  F46A              push.l  [r6]
  FFF7733D  FB527EF8F9FF      mov.l   #aGrpFsNegativeB, r5; "GRP_FS: negative buf ref(dev:0x%x blk:0"...  ; XREF OUT: 0xFFF9F87E:aGrpFsNegativeB
  FFF77343  7EA5              push.l  r5
  FFF77345  05853200          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF77349  710010            add     #10h, sp, sp
loc_FFF7734C:
  ; XREF IN: 0xFFF77334(Code_Near_Jump)
  FFF7734C  3E6100            mov.l   #0, 4[r6]
  FFF7734F  EF61              mov.l   r6, r1
  FFF77351  396FFC            bsr.w   sub_FFF76FC0  ; XREF OUT: 0xFFF76FC0:sub_FFF76FC0
  FFF77354  B965              movu.w  8[r6], r5
  FFF77356  7C95              btst    #9, r5
  FFF77358  10                beq.s   loc_FFF77360  ; XREF OUT: 0xFFF77360:loc_FFF77360
  FFF77359  6602              mov.l   #0, r2
  FFF7735B  EF71              mov.l   r7, r1
  FFF7735D  394300            bsr.w   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
loc_FFF77360:
  ; XREF IN: 0xFFF77358(Code_Near_Jump)
  FFF77360  EC65              mov.l   [r6], r5
  FFF77362  6105              cmp     #0, r5
  FFF77364  2807              bge.b   loc_FFF7736B  ; XREF OUT: 0xFFF7736B:loc_FFF7736B
  FFF77366  EF61              mov.l   r6, r1
  FFF77368  39E2FE            bsr.w   sub_FFF7724A  ; XREF OUT: 0xFFF7724A:sub_FFF7724A
loc_FFF7736B:
  ; XREF IN: 0xFFF772F5(Code_Near_Jump), 0xFFF77330(Code_Near_Jump), 0xFFF77364(Code_Near_Jump)
  FFF7736B  3F6702            rtsd    #8, r6-r7
