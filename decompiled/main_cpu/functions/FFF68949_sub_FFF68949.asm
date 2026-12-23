; ============================================================================
; Function: sub_FFF68949
; Address:  0xFFF68949 - 0xFFF68976 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68A29 (sub_FFF68976) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF65FF8 (sub_FFF65FF8) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
; ============================================================================

sub_FFF68949:
  ; XREF IN: 0xFFF68A29(Code_Near_Call)
  FFF68949  FB5E905F01        mov.l   #byte_15F90, r5  ; XREF OUT: 0x00015F90:byte_15F90
  FFF6894E  7EA5              push.l  r5
  FFF68950  6040              sub     #4, sp
  FFF68952  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF68958  5854              movu.b  [r5], r4
  FFF6895A  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF68960  6C54              shll    #5, r4
  FFF68962  6603              mov.l   #0, r3
  FFF68964  F80401            mov.b   #1, 4+var_4[sp]
  FFF68967  4B41              add     r4, r1
  FFF68969  6614              mov.l   #1, r4
  FFF6896B  EF32              mov.l   r3, r2
  FFF6896D  058BD6FF          bsr.a   sub_FFF65FF8  ; XREF OUT: 0xFFF65FF8:sub_FFF65FF8
  FFF68971  6280              add     #8, sp
  FFF68973  6601              mov.l   #0, r1
  FFF68975  02                rts
