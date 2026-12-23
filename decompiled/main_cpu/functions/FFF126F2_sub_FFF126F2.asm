; ============================================================================
; Function: sub_FFF126F2
; Address:  0xFFF126F2 - 0xFFF1272E (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0657A (sub_FFF06567) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
; ============================================================================

sub_FFF126F2:
  ; XREF IN: 0xFFF0657A(Code_Near_Call)
  FFF126F2  7EA6              push.l  r6
  FFF126F4  6616              mov.l   #1, r6
  FFF126F6  FB5E09C008        mov.l   #byte_8C009, r5  ; XREF OUT: 0x0008C009:byte_8C009
  FFF126FB  FB12000000E1      mov.l   #-1F000000h, r1
  FFF12701  F15720            bset    #7, 20h[r5].b
  FFF12704  393311            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF12707  EF61              mov.l   r6, r1
  FFF12709  0599FDFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1270D  FB3208370000      mov.l   #byte_3708, r3  ; XREF OUT: 0x00003708:byte_3708
  FFF12713  3D3100            mov.w   #0, 2[r3]
  FFF12716  FB4E08C008        mov.l   #byte_8C008, r4  ; XREF OUT: 0x0008C008:byte_8C008
loc_FFF1271B:
  ; XREF IN: 0xFFF12727(Code_Near_Jump)
  FFF1271B  F54640            btst    #6, 40h[r4].b
  FFF1271E  14                beq.s   loc_FFF12722  ; XREF OUT: 0xFFF12722:loc_FFF12722
  FFF1271F  6606              mov.l   #0, r6
  FFF12721  08                bra.s   loc_FFF12729  ; XREF OUT: 0xFFF12729:loc_FFF12729
loc_FFF12722:
  ; XREF IN: 0xFFF1271E(Code_Near_Jump)
  FFF12722  B83D              movu.w  2[r3], r5
  FFF12724  755596            cmp     #-6Ah, r5
  FFF12727  23F4              bltu.b  loc_FFF1271B  ; XREF OUT: 0xFFF1271B:loc_FFF1271B
loc_FFF12729:
  ; XREF IN: 0xFFF12721(Code_Near_Jump)
  FFF12729  EF61              mov.l   r6, r1
  FFF1272B  3F6601            rtsd    #4, r6-r6
