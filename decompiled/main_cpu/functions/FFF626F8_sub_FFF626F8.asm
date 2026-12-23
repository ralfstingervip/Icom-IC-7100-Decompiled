; ============================================================================
; Function: sub_FFF626F8
; Address:  0xFFF626F8 - 0xFFF6276A (size=114 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF627B0 (sub_FFF6276A) [Code_Near_Call]
;   <- 0xFFF627DA (sub_FFF6276A) [Code_Near_Call]
;   <- 0xFFF62802 (sub_FFF6276A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF626F8:
  ; XREF IN: 0xFFF627B0(Code_Near_Call), 0xFFF627DA(Code_Near_Call), 0xFFF62802(Code_Near_Call)
  FFF626F8  6E6B              pushm   r6-r11
  FFF626FA  60C0              sub     #0Ch, sp
  FFF626FC  EF49              mov.l   r4, r9
  FFF626FE  EF36              mov.l   r3, r6
  FFF62700  EC33              mov.l   [r3], r3
  FFF62702  EF2A              mov.l   r2, r10
  FFF62704  EF1B              mov.l   r1, r11
  FFF62706  EF02              mov.l   sp, r2
  FFF62708  6684              mov.l   #8, r4
  FFF6270A  EF91              mov.l   r9, r1
  FFF6270C  39D71C            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF6270F  6607              mov.l   #0, r7
  FFF62711  6101              cmp     #0, r1
  FFF62713  16                beq.s   loc_FFF62719  ; XREF OUT: 0xFFF62719:loc_FFF62719
  FFF62714  F86600            mov.l   #0, [r6]
  FFF62717  2E4E              bra.b   loc_FFF62765  ; XREF OUT: 0xFFF62765:loc_FFF62765
loc_FFF62719:
  ; XREF IN: 0xFFF62713(Code_Near_Jump), 0xFFF62763(Code_Near_Jump)
  FFF62719  710104            add     #0Ch+var_8, sp, r1
  FFF6271C  3953FF            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF6271F  EC65              mov.l   [r6], r5
  FFF62721  711808            add     #8, r1, r8
  FFF62724  ED0F0A            mov.l   0Ch+arg_0[sp], r15
  FFF62727  4B85              add     r8, r5
  FFF62729  EF17              mov.l   r1, r7
  FFF6272B  475F              cmp     r5, r15
  FFF6272D  232D              bltu.b  loc_FFF6275A  ; XREF OUT: 0xFFF6275A:loc_FFF6275A
  FFF6272F  6643              mov.l   #4, r3
  FFF62731  EFA1              mov.l   r10, r1
  FFF62733  EF02              mov.l   sp, r2
  FFF62735  05C68E01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF62739  6101              cmp     #0, r1
  FFF6273B  210D              bne.b   loc_FFF62748  ; XREF OUT: 0xFFF62748:loc_FFF62748
  FFF6273D  EC65              mov.l   [r6], r5
  FFF6273F  6245              add     #4, r5
  FFF62741  E3B5              mov.l   r5, [r11]
  FFF62743  E7B701            mov.l   r7, 4[r11]
  FFF62746  2E1F              bra.b   loc_FFF62765  ; XREF OUT: 0xFFF62765:loc_FFF62765
loc_FFF62748:
  ; XREF IN: 0xFFF6273B(Code_Near_Jump)
  FFF62748  EC63              mov.l   [r6], r3
  FFF6274A  6684              mov.l   #8, r4
  FFF6274C  4B83              add     r8, r3
  FFF6274E  E363              mov.l   r3, [r6]
  FFF62750  EF91              mov.l   r9, r1
  FFF62752  EF02              mov.l   sp, r2
  FFF62754  398F1C            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF62757  6101              cmp     #0, r1
  FFF62759  16                beq.s   loc_FFF6275F  ; XREF OUT: 0xFFF6275F:loc_FFF6275F
loc_FFF6275A:
  ; XREF IN: 0xFFF6272D(Code_Near_Jump)
  FFF6275A  6607              mov.l   #0, r7
  FFF6275C  F86600            mov.l   #0, [r6]
loc_FFF6275F:
  ; XREF IN: 0xFFF62759(Code_Near_Jump)
  FFF6275F  EC65              mov.l   [r6], r5
  FFF62761  6105              cmp     #0, r5
  FFF62763  21B6              bne.b   loc_FFF62719  ; XREF OUT: 0xFFF62719:loc_FFF62719
loc_FFF62765:
  ; XREF IN: 0xFFF62717(Code_Near_Jump), 0xFFF62746(Code_Near_Jump)
  FFF62765  EF71              mov.l   r7, r1
  FFF62767  3F6B09            rtsd    #24h, r6-r11
