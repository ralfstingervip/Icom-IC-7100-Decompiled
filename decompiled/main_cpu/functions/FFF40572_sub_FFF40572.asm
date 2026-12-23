; ============================================================================
; Function: sub_FFF40572
; Address:  0xFFF40572 - 0xFFF40592 (size=32 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF41200 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF4120F (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF412C3 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF41308 (sub_FFF411F8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40592 (sub_FFF40592) [Code_Near_Call]
; ============================================================================

sub_FFF40572:
  ; XREF IN: 0xFFF41200(Code_Near_Call), 0xFFF4120F(Code_Near_Call), 0xFFF412C3(Code_Near_Call), 0xFFF41308(Code_Near_Call)
  FFF40572  7EA6              push.l  r6
  FFF40574  FB5E408108        mov.l   #byte_88140, r5  ; XREF OUT: 0x00088140:byte_88140
  FFF40579  5B16              movu.b  r1, r6
  FFF4057B  B8DA              movu.w  6[r5], r2
  FFF4057D  EF61              mov.l   r6, r1
  FFF4057F  391300            bsr.w   sub_FFF40592  ; XREF OUT: 0xFFF40592:sub_FFF40592
  FFF40582  EF65              mov.l   r6, r5
  FFF40584  FB4214370000      mov.l   #byte_3714, r4  ; XREF OUT: 0x00003714:byte_3714
  FFF4058A  6365              mul     #6, r5
  FFF4058C  FEC541            movu.b  [r5, r4], r1
  FFF4058F  3F6601            rtsd    #4, r6-r6
