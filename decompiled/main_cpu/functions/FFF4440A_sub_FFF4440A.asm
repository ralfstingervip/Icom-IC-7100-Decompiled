; ============================================================================
; Function: sub_FFF4440A
; Address:  0xFFF4440A - 0xFFF444B6 (size=172 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44393 (sub_FFF44368) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF4356F (sub_FFF4356F) [Code_Near_Call]
;   -> 0xFFF34F20 (sub_FFF34F20) [Code_Near_Call]
; ============================================================================

sub_FFF4440A:
  ; XREF IN: 0xFFF44393(Code_Near_Call)
  FFF4440A  FB32E4E90000      mov.l   #byte_E9E4, r3  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF44410  F433              btst    #3, [r3].b
  FFF44412  2075              beq.b   loc_FFF44487  ; XREF OUT: 0xFFF44487:loc_FFF44487
  FFF44414  054D54FD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF44418  6101              cmp     #0, r1
  FFF4441A  2178              bne.b   loc_FFF44492  ; XREF OUT: 0xFFF44492:loc_FFF44492
  FFF4441C  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF44422  F455              btst    #5, [r5].b
  FFF44424  216E              bne.b   loc_FFF44492  ; XREF OUT: 0xFFF44492:loc_FFF44492
  FFF44426  F055              bset    #5, [r5].b
  FFF44428  FB52BBD50000      mov.l   #byte_D5BB, r5  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF4442E  5854              movu.b  [r5], r4
  FFF44430  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF44436  595193            movu.b  93h[r5], r1
  FFF44439  4714              cmp     r1, r4
  FFF4443B  280E              bge.b   loc_FFF44449  ; XREF OUT: 0xFFF44449:loc_FFF44449
  FFF4443D  0532F1FF          bsr.a   sub_FFF4356F  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
  FFF44441  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF44447  F057              bset    #7, [r5].b
loc_FFF44449:
  ; XREF IN: 0xFFF4443B(Code_Near_Jump)
  FFF44449  FB42BDD50000      mov.l   #byte_D5BD, r4  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF4444F  5845              movu.b  [r4], r5
  FFF44451  7555FF            cmp     #-1, r5
  FFF44454  2015              beq.b   loc_FFF44469  ; XREF OUT: 0xFFF44469:loc_FFF44469
  FFF44456  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4445C  F056              bset    #6, [r5].b
  FFF4445E  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF44464  F056              bset    #6, [r5].b
  FFF44466  F844FF            mov.b   #-1, [r4]
loc_FFF44469:
  ; XREF IN: 0xFFF44454(Code_Near_Jump)
  FFF44469  FB42BED50000      mov.l   #byte_D5BE, r4  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF4446F  5845              movu.b  [r4], r5
  FFF44471  75552A            cmp     #2Ah, r5 ; '*'
  FFF44474  2B1E              ble.b   loc_FFF44492  ; XREF OUT: 0xFFF44492:loc_FFF44492
  FFF44476  F8442A            mov.b   #2Ah, [r4] ; '*'
  FFF44479  05A70AFF          bsr.a   sub_FFF34F20  ; XREF OUT: 0xFFF34F20:sub_FFF34F20
  FFF4447D  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF44483  F056              bset    #6, [r5].b
  FFF44485  2E0D              bra.b   loc_FFF44492  ; XREF OUT: 0xFFF44492:loc_FFF44492
loc_FFF44487:
  ; XREF IN: 0xFFF44412(Code_Near_Jump)
  FFF44487  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4448D  F455              btst    #5, [r5].b
  FFF4448F  13                beq.s   loc_FFF44492  ; XREF OUT: 0xFFF44492:loc_FFF44492
  FFF44490  F05D              bclr    #5, [r5].b
loc_FFF44492:
  ; XREF IN: 0xFFF4441A(Code_Near_Jump), 0xFFF44424(Code_Near_Jump), 0xFFF44474(Code_Near_Jump), 0xFFF44485(Code_Near_Jump), 0xFFF4448F(Code_Near_Jump)
  FFF44492  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF44498  F454              btst    #4, [r5].b
  FFF4449A  FCDB42            scgeu.l r4
  FFF4449D  F455              btst    #5, [r5].b
  FFF4449F  2111              bne.b   loc_FFF444B0  ; XREF OUT: 0xFFF444B0:loc_FFF444B0
  FFF444A1  FB32E4E90000      mov.l   #byte_E9E4, r3  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF444A7  F435              btst    #5, [r3].b
  FFF444A9  17                beq.s   loc_FFF444B0  ; XREF OUT: 0xFFF444B0:loc_FFF444B0
  FFF444AA  6104              cmp     #0, r4
  FFF444AC  19                bne.s   loc_FFF444B5  ; XREF OUT: 0xFFF444B5:loc_FFF444B5
  FFF444AD  F054              bset    #4, [r5].b
  FFF444AF  02                rts
loc_FFF444B0:
  ; XREF IN: 0xFFF4449F(Code_Near_Jump), 0xFFF444A9(Code_Near_Jump)
  FFF444B0  6104              cmp     #0, r4
  FFF444B2  13                beq.s   loc_FFF444B5  ; XREF OUT: 0xFFF444B5:loc_FFF444B5
  FFF444B3  F05C              bclr    #4, [r5].b
loc_FFF444B5:
  ; XREF IN: 0xFFF444AC(Code_Near_Jump), 0xFFF444B2(Code_Near_Jump)
  FFF444B5  02                rts
