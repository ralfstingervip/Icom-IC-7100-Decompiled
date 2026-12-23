; ============================================================================
; Function: sub_FFF0B6D1
; Address:  0xFFF0B6D1 - 0xFFF0B706 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0AC56 (sub_FFF0AC49) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF36E17 (sub_FFF36E17) [Code_Near_Call]
;   -> 0xFFF36E39 (sub_FFF36E39) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
; ============================================================================

sub_FFF0B6D1:
  ; XREF IN: 0xFFF0AC56(Code_Near_Call), 0xFFF7DC78(Data_Offset)
  FFF0B6D1  7EA6              push.l  r6
  FFF0B6D3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0B6D9  EF16              mov.l   r1, r6
  FFF0B6DB  F457              btst    #7, [r5].b
  FFF0B6DD  11                beq.s   loc_FFF0B6E6  ; XREF OUT: 0xFFF0B6E6:loc_FFF0B6E6
  FFF0B6DE  7545FF            mov.l   #-1, r5
  FFF0B6E1  FD2065            mov.b   r5, [r6+]
  FFF0B6E4  2E1D              bra.b   loc_FFF0B701  ; XREF OUT: 0xFFF0B701:loc_FFF0B701
loc_FFF0B6E6:
  ; XREF IN: 0xFFF0B6DD(Code_Near_Jump)
  FFF0B6E6  0531B702          bsr.a   sub_FFF36E17  ; XREF OUT: 0xFFF36E17:sub_FFF36E17
  FFF0B6EA  6101              cmp     #0, r1
  FFF0B6EC  16                beq.s   loc_FFF0B6F2  ; XREF OUT: 0xFFF0B6F2:loc_FFF0B6F2
  FFF0B6ED  054CB702          bsr.a   sub_FFF36E39  ; XREF OUT: 0xFFF36E39:sub_FFF36E39
  FFF0B6F1  0D                bra.s   loc_FFF0B6F6  ; XREF OUT: 0xFFF0B6F6:loc_FFF0B6F6
loc_FFF0B6F2:
  ; XREF IN: 0xFFF0B6EC(Code_Near_Jump)
  FFF0B6F2  05BE3F03          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
loc_FFF0B6F6:
  ; XREF IN: 0xFFF0B6F1(Code_Near_Jump)
  FFF0B6F6  EF12              mov.l   r1, r2
  FFF0B6F8  6613              mov.l   #1, r3
  FFF0B6FA  EF61              mov.l   r6, r1
  FFF0B6FC  39B3F2            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0B6FF  EF16              mov.l   r1, r6
loc_FFF0B701:
  ; XREF IN: 0xFFF0B6E4(Code_Near_Jump)
  FFF0B701  EF61              mov.l   r6, r1
  FFF0B703  3F6601            rtsd    #4, r6-r6
