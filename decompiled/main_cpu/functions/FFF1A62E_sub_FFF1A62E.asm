; ============================================================================
; Function: sub_FFF1A62E
; Address:  0xFFF1A62E - 0xFFF1A63C (size=108 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF1A7C7 (sub_FFF1A79B) [Code_Near_Call]
;   <- 0xFFF1A871 (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1A62E..0xFFF1A63C ---
sub_FFF1A62E:
  ; XREF IN: 0xFFF1A7C7(Code_Near_Call), 0xFFF1A871(Code_Near_Call)
  FFF1A62E  5B15              movu.b  r1, r5
  FFF1A630  6115              cmp     #1, r5
  FFF1A632  14                beq.s   loc_FFF1A636  ; XREF OUT: 0xFFF1A636:loc_FFF1A636
  FFF1A633  6601              mov.l   #0, r1
  FFF1A635  02                rts
loc_FFF1A636:
  ; XREF IN: 0xFFF1A632(Code_Near_Jump)
  FFF1A636  5B21              movu.b  r2, r1
  FFF1A638  5F32              movu.w  r3, r2
  FFF1A63A  2E96              bra.b   loc_FFF1A5D0  ; XREF OUT: 0xFFF1A5D0:loc_FFF1A5D0
; --- Chunk 0xFFF1A5D0..0xFFF1A62E ---
loc_FFF1A5D0:
  ; XREF IN: 0xFFF1A63A(Code_Near_Jump)
  FFF1A5D0  5B11              movu.b  r1, r1
  FFF1A5D2  5F24              movu.w  r2, r4
  FFF1A5D4  6121              cmp     #2, r1
  FFF1A5D6  200C              beq.b   loc_FFF1A5E2  ; XREF OUT: 0xFFF1A5E2:loc_FFF1A5E2
  FFF1A5D8  6131              cmp     #3, r1
  FFF1A5DA  201E              beq.b   loc_FFF1A5F8  ; XREF OUT: 0xFFF1A5F8:loc_FFF1A5F8
  FFF1A5DC  6141              cmp     #4, r1
  FFF1A5DE  2046              beq.b   loc_FFF1A624  ; XREF OUT: 0xFFF1A624:loc_FFF1A624
  FFF1A5E0  2E47              bra.b   loc_FFF1A627  ; XREF OUT: 0xFFF1A627:loc_FFF1A627
loc_FFF1A5E2:
  ; XREF IN: 0xFFF1A5D6(Code_Near_Jump)
  FFF1A5E2  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1A5E8  7604F401          cmp     #1F4h, r4
  FFF1A5EC  2A06              bgt.b   loc_FFF1A5F2  ; XREF OUT: 0xFFF1A5F2:loc_FFF1A5F2
  FFF1A5EE  B8B1              movu.w  4[r3], r1
  FFF1A5F0  2E3B              bra.b   loc_FFF1A62B  ; XREF OUT: 0xFFF1A62B:loc_FFF1A62B
loc_FFF1A5F2:
  ; XREF IN: 0xFFF1A5EC(Code_Near_Jump)
  FFF1A5F2  B8B5              movu.w  4[r3], r5
  FFF1A5F4  62C5              add     #0Ch, r5
  FFF1A5F6  2E24              bra.b   loc_FFF1A61A  ; XREF OUT: 0xFFF1A61A:loc_FFF1A61A
loc_FFF1A5F8:
  ; XREF IN: 0xFFF1A5DA(Code_Near_Jump)
  FFF1A5F8  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1A5FE  5A355901          movu.b  159h[r3], r5
  FFF1A602  FB2276AFF8FF      mov.l   #unk_FFF8AF76, r2  ; XREF OUT: 0xFFF8AF76:unk_FFF8AF76
  FFF1A608  6335              mul     #3, r5
  FFF1A60A  4A355A01          add     15Ah[r3], r5
  FFF1A60E  FED521            movu.w  [r5, r2], r1
  FFF1A611  7604F401          cmp     #1F4h, r4
  FFF1A615  2B16              ble.b   loc_FFF1A62B  ; XREF OUT: 0xFFF1A62B:loc_FFF1A62B
  FFF1A617  71150C            add     #0Ch, r1, r5
loc_FFF1A61A:
  ; XREF IN: 0xFFF1A5F6(Code_Near_Jump)
  FFF1A61A  FD749519          divu    #19h, r5
  FFF1A61E  751519            mul     #19h, r5
  FFF1A621  EF51              mov.l   r5, r1
  FFF1A623  08                bra.s   loc_FFF1A62B  ; XREF OUT: 0xFFF1A62B:loc_FFF1A62B
loc_FFF1A624:
  ; XREF IN: 0xFFF1A5DE(Code_Near_Jump)
  FFF1A624  6601              mov.l   #0, r1
  FFF1A626  0D                bra.s   loc_FFF1A62B  ; XREF OUT: 0xFFF1A62B:loc_FFF1A62B
loc_FFF1A627:
  ; XREF IN: 0xFFF1A5E0(Code_Near_Jump)
  FFF1A627  FB1ADC05          mov.l   #5DCh, r1
loc_FFF1A62B:
  ; XREF IN: 0xFFF1A5F0(Code_Near_Jump), 0xFFF1A615(Code_Near_Jump), 0xFFF1A623(Code_Near_Jump), 0xFFF1A626(Code_Near_Jump)
  FFF1A62B  5F11              movu.w  r1, r1
  FFF1A62D  02                rts
